import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../models/trail.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import 'trail_details_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  late Future<List<Trail>> _trailsFuture;
  String? _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _trailsFuture = ApiService().getTrails();
  }

  void _showFilterSheet() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.discoverFilterDifficulty,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text(l10n.discoverAllRoutes),
              leading: Radio<String?>(
                value: null,
                groupValue: _selectedDifficulty,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    _selectedDifficulty = null;
                    _trailsFuture = ApiService().getTrails();
                  });
                },
              ),
            ),
            ListTile(
              title: Text(l10n.discoverEasy),
              leading: Radio<String?>(
                value: 'Easy',
                groupValue: _selectedDifficulty,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    _selectedDifficulty = 'Easy';
                    _trailsFuture = ApiService().getTrailsByDifficulty('Easy');
                  });
                },
              ),
            ),
            ListTile(
              title: Text(l10n.discoverModerate),
              leading: Radio<String?>(
                value: 'Moderate',
                groupValue: _selectedDifficulty,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    _selectedDifficulty = 'Moderate';
                    _trailsFuture = ApiService().getTrailsByDifficulty(
                      'Moderate',
                    );
                  });
                },
              ),
            ),
            ListTile(
              title: Text(l10n.discoverHard),
              leading: Radio<String?>(
                value: 'Hard',
                groupValue: _selectedDifficulty,
                onChanged: (value) {
                  Navigator.pop(context);
                  setState(() {
                    _selectedDifficulty = 'Hard';
                    _trailsFuture = ApiService().getTrailsByDifficulty('Hard');
                  });
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI Recommendations Header
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE9D5FF), Color(0xFFDBEAFE)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      size: 16,
                      color: AppTheme.purple600,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.discoverAiReco,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.discoverAiRecoSubtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Find Routes Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.discoverHeading,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              OutlinedButton.icon(
                onPressed: _showFilterSheet,
                icon: const Icon(Icons.tune, size: 16),
                label: Text(
                  _selectedDifficulty != null
                      ? l10n.discoverFilterLabel(_selectedDifficulty!)
                      : l10n.filter,
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  textStyle: const TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Trails List from API
          FutureBuilder<List<Trail>>(
            future: _trailsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: AppTheme.red600,
                      ),
                      const SizedBox(height: 8),
                      Text(l10n.errorLoadingPrefix + snapshot.error.toString()),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _trailsFuture = ApiService().getTrails();
                          });
                        },
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                );
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text(l10n.discoverNoTrails));
              }

              return Column(
                children: snapshot.data!
                    .map((trail) => _TrailCard(trail: trail))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TrailCard extends StatefulWidget {
  final Trail trail;

  const _TrailCard({required this.trail});

  @override
  State<_TrailCard> createState() => _TrailCardState();
}

class _TrailCardState extends State<_TrailCard> {
  Map<String, dynamic>? _weather;

  Trail get trail => widget.trail;

  @override
  void initState() {
    super.initState();
    if (trail.latitude != null && trail.longitude != null) {
      _loadWeather();
    }
  }

  Future<void> _loadWeather() async {
    try {
      final data = await ApiService().getWeather(
        trail.latitude!,
        trail.longitude!,
      );
      if (mounted) setState(() => _weather = data);
    } catch (_) {}
  }

  String _translateDifficulty(BuildContext context, String difficulty) {
    final l10n = AppLocalizations.of(context)!;
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return l10n.discoverEasy;
      case 'moderate':
        return l10n.discoverModerate;
      case 'hard':
        return l10n.discoverHard;
      default:
        return difficulty;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Trail Image
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: CachedNetworkImage(
                  imageUrl: trail.imageUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 180,
                    color: AppTheme.gray100,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 180,
                    color: AppTheme.gray100,
                    child: const Center(child: Icon(Icons.landscape, size: 48)),
                  ),
                ),
              ),
              // Difficulty Badge
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.getDifficultyColor(trail.difficulty),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _translateDifficulty(context, trail.difficulty),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getDifficultyTextColor(trail.difficulty),
                    ),
                  ),
                ),
              ),
              // Rating Badge
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(242),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, size: 14, color: AppTheme.yellow500),
                      const SizedBox(width: 4),
                      Text(
                        trail.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Weather Badge
              if (_weather != null)
                Positioned(
                  top: 8,
                  right: 70,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE).withAlpha(230),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.thermostat,
                          size: 14,
                          color: AppTheme.blue600,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${_weather!['temperature']?.toStringAsFixed(0) ?? '--'}°C',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.blue800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          // Trail Info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trail.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: AppTheme.gray500),
                    const SizedBox(width: 4),
                    Text(
                      trail.location,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  trail.description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.gray700,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.straighten, size: 14, color: AppTheme.gray500),
                    const SizedBox(width: 4),
                    Text(
                      '${trail.distance} km',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.schedule, size: 14, color: AppTheme.gray500),
                    const SizedBox(width: 4),
                    Text(
                      trail.duration,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                    ),
                    const Spacer(),
                    Icon(Icons.people, size: 14, color: AppTheme.gray500),
                    const SizedBox(width: 4),
                    Text(
                      '${trail.participants} ${l10n.discoverTouristsSuffix}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (trail.tags.isNotEmpty)
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ...trail.tags
                          .take(2)
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppTheme.gray300),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                tag,
                                style: Theme.of(
                                  context,
                                ).textTheme.bodySmall?.copyWith(fontSize: 11),
                              ),
                            ),
                          ),
                      if (trail.tags.length > 2)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppTheme.gray300),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '+${trail.tags.length - 2}',
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(fontSize: 11),
                          ),
                        ),
                    ],
                  ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.blue50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppTheme.blue800,
                                  fontSize: 12,
                                ),
                            children: [
                              const TextSpan(
                                text: 'AI: ',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(text: trail.aiRecommendation),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  TrailDetailsScreen(trailId: trail.id),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          textStyle: const TextStyle(fontSize: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(l10n.discoverViewTrail),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.discoverGoToFriendsTab),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.black,
                          side: BorderSide(color: AppTheme.gray300),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          textStyle: const TextStyle(fontSize: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(l10n.discoverFindFriends),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
