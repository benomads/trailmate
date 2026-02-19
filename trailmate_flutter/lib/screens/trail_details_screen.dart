import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:path_provider/path_provider.dart';
import '../models/trail.dart';
import '../services/api_service.dart';
import '../services/offline_tile_provider.dart';
import '../theme/app_theme.dart';
import 'offline_map_screen.dart';

class TrailDetailsScreen extends StatefulWidget {
  final int trailId;

  const TrailDetailsScreen({super.key, required this.trailId});

  @override
  State<TrailDetailsScreen> createState() => _TrailDetailsScreenState();
}

class _TrailDetailsScreenState extends State<TrailDetailsScreen> {
  bool _isFavorite = false;
  late Future<Trail> _trailFuture;
  Map<String, dynamic>? _weather;
  bool _weatherLoading = false;
  String? _offlineTilesPath;

  @override
  void initState() {
    super.initState();
    _trailFuture = ApiService().getTrailById(widget.trailId);
    _checkFavorite();
    _trailFuture.then((trail) {
      if (trail.latitude != null && trail.longitude != null) {
        _loadWeather(trail.latitude!, trail.longitude!);
      }
      _resolveOfflinePath(trail.name);
    });
  }

  Future<void> _resolveOfflinePath(String trailName) async {
    if (kIsWeb) return;
    final dir = await getApplicationDocumentsDirectory();
    final path =
        '${dir.path}/offline_tiles/${trailName.replaceAll(' ', '_')}';
    if (mounted) {
      setState(() => _offlineTilesPath = path);
    }
  }

  void _checkFavorite() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser != null) {
      try {
        final isFav = await ApiService().isFavorite(
          currentUser['userId'],
          widget.trailId,
          'trail',
        );
        if (mounted) setState(() => _isFavorite = isFav);
      } catch (_) {}
    }
  }

  void _toggleFavorite() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) return;
    try {
      await ApiService().toggleFavorite(
        currentUser['userId'],
        widget.trailId,
        'trail',
      );
      setState(() => _isFavorite = !_isFavorite);
    } catch (_) {}
  }

  Future<void> _loadWeather(double lat, double lng) async {
    if (_weatherLoading) return;
    setState(() => _weatherLoading = true);
    try {
      final data = await ApiService().getWeather(lat, lng);
      if (mounted) setState(() => _weather = data);
    } catch (_) {}
    if (mounted) setState(() => _weatherLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Trail>(
        future: _trailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                '${AppLocalizations.of(context)!.errorPrefix}${snapshot.error}',
              ),
            );
          } else if (!snapshot.hasData) {
            return Center(
              child: Text(AppLocalizations.of(context)!.trailNotFound),
            );
          }

          final trail = snapshot.data!;
          return CustomScrollView(
            slivers: [
              _buildAppBar(context, trail),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context, trail),
                      const SizedBox(height: 16),
                      if (_weather != null || _weatherLoading) ...[
                        _buildWeatherCard(context),
                        const SizedBox(height: 16),
                      ],
                      _buildStats(context, trail),
                      const SizedBox(height: 24),
                      if (trail.latitude != null &&
                          trail.longitude != null) ...[
                        _buildMapSection(context, trail),
                        const SizedBox(height: 24),
                      ],
                      _buildDescription(context, trail),
                      const SizedBox(height: 24),
                      _buildAIRecommendation(context, trail),
                      const SizedBox(height: 24),
                      _buildTags(trail),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
      bottomSheet: _buildBottomAction(context),
    );
  }

  Widget _buildWeatherCard(BuildContext context) {
    if (_weatherLoading) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.blue50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.blue100),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 8),
            Text(AppLocalizations.of(context)!.trailWeatherLoading),
          ],
        ),
      );
    }

    if (_weather == null) return const SizedBox.shrink();

    final temp = _weather!['temperature']?.toStringAsFixed(0) ?? '--';
    final desc = _weather!['description'] ?? '';
    final humidity = _weather!['humidity'] ?? 0;
    final wind = _weather!['windSpeed']?.toStringAsFixed(1) ?? '0';
    final icon = _weather!['icon'] ?? '01d';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE0F2FE), Color(0xFFBAE6FD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.blue100),
      ),
      child: Row(
        children: [
          Image.network(
            'https://openweathermap.org/img/wn/$icon@2x.png',
            width: 56,
            height: 56,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.cloud, size: 40, color: AppTheme.blue600),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$temp°C',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.blue800,
                  ),
                ),
                Text(
                  desc,
                  style: TextStyle(color: AppTheme.blue800, fontSize: 13),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.water_drop, size: 14, color: AppTheme.blue600),
                  const SizedBox(width: 4),
                  Text(
                    '$humidity%',
                    style: TextStyle(fontSize: 12, color: AppTheme.blue800),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.air, size: 14, color: AppTheme.blue600),
                  const SizedBox(width: 4),
                  Text(
                    '$wind m/s',
                    style: TextStyle(fontSize: 12, color: AppTheme.blue800),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMapSection(BuildContext context, Trail trail) {
    final center = LatLng(trail.latitude!, trail.longitude!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.trailMap,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 200,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: center,
                initialZoom: 13,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.none,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  tileProvider: _offlineTilesPath != null
                      ? OfflineTileProvider(_offlineTilesPath!)
                      : CancellableNetworkTileProvider(),
                  userAgentPackageName: 'com.trailmate.app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: center,
                      width: 36,
                      height: 36,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppTheme.green600,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.terrain,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: trail.latitude == null || trail.longitude == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OfflineMapScreen(
                              trailName: trail.name,
                              latitude: trail.latitude!,
                              longitude: trail.longitude!,
                              waypoints: trail.waypoints,
                            ),
                          ),
                        );
                      },
                icon: const Icon(Icons.fullscreen, size: 18),
                label: Text(AppLocalizations.of(context)!.trailOpenMap),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: BorderSide(color: AppTheme.gray300),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: trail.latitude == null || trail.longitude == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OfflineMapScreen(
                              trailName: trail.name,
                              latitude: trail.latitude!,
                              longitude: trail.longitude!,
                              waypoints: trail.waypoints,
                            ),
                          ),
                        );
                      },
                icon: Icon(
                  Icons.download_for_offline_outlined,
                  size: 18,
                  color: AppTheme.green600,
                ),
                label: Text(
                  AppLocalizations.of(context)!.trailOffline,
                  style: TextStyle(color: AppTheme.green700),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppTheme.green600),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context, Trail trail) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: AppTheme.primary,
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              trail.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppTheme.gray300,
                child: const Icon(Icons.image_not_supported, size: 50),
              ),
            ),
            // Dark gradient at top so back/action icons are always visible
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.black.withValues(alpha: 0.55),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite ? Colors.red : Colors.white,
          ),
          onPressed: _toggleFavorite,
        ),
        IconButton(
          icon: const Icon(Icons.share, color: Colors.white),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  AppLocalizations.of(
                    context,
                  )!.trailSharePrefix(trail.name),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, Trail trail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                trail.name,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.getDifficultyColor(trail.difficulty),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                trail.difficulty,
                style: TextStyle(
                  color: AppTheme.getDifficultyTextColor(trail.difficulty),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.location_on, size: 16, color: AppTheme.gray500),
            const SizedBox(width: 4),
            Text(
              trail.location,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.gray600),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context, Trail trail) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.gray50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.gray200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatTile(
            icon: Icons.straighten,
            label: AppLocalizations.of(context)!.trailDistance,
            value: trail.distance,
          ),
          _StatTile(
            icon: Icons.timer_outlined,
            label: AppLocalizations.of(context)!.trailTime,
            value: trail.duration,
          ),
          _StatTile(
            icon: Icons.star,
            label: AppLocalizations.of(context)!.trailRating,
            value: trail.rating.toString(),
            iconColor: Colors.amber,
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(BuildContext context, Trail trail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.trailDescription,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          trail.description,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.gray700,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildAIRecommendation(BuildContext context, Trail trail) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.purple50, AppTheme.blue50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.purple100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AppTheme.purple600, size: 20),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.trailAiReco,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.purple800,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            trail.aiRecommendation,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppTheme.purple800),
          ),
        ],
      ),
    );
  }

  Widget _buildTags(Trail trail) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: trail.tags
          .map(
            (tag) => Chip(
              label: Text(tag),
              backgroundColor: AppTheme.gray100,
              labelStyle: TextStyle(color: AppTheme.gray700, fontSize: 12),
              padding: EdgeInsets.zero,
            ),
          )
          .toList(),
    );
  }

  Future<void> _openInMaps(Trail trail) async {
    final query = Uri.encodeComponent('${trail.name} ${trail.location}');
    final googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$query',
    );

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context)!.trailMapsError)),
        );
      }
    }
  }

  Widget _buildBottomAction(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 54,
          child: FutureBuilder<Trail>(
            future: _trailFuture,
            builder: (context, snapshot) {
              return ElevatedButton.icon(
                onPressed: snapshot.hasData
                    ? () => _openInMaps(snapshot.data!)
                    : null,
                icon: const Icon(Icons.navigation),
                label: Text(
                  AppLocalizations.of(context)!.trailStartRoute,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor ?? AppTheme.green600, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(label, style: TextStyle(color: AppTheme.gray500, fontSize: 12)),
      ],
    );
  }
}
