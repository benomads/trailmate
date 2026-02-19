import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:trailmate_flutter/l10n/app_localizations.dart';
import '../models/trail.dart';
import '../services/offline_tile_provider.dart';
import '../theme/app_theme.dart';

class OfflineMapScreen extends StatefulWidget {
  final String trailName;
  final double latitude;
  final double longitude;
  final List<TrailWaypoint> waypoints;

  const OfflineMapScreen({
    super.key,
    required this.trailName,
    required this.latitude,
    required this.longitude,
    this.waypoints = const [],
  });

  @override
  State<OfflineMapScreen> createState() => _OfflineMapScreenState();
}

class _OfflineMapScreenState extends State<OfflineMapScreen> {
  final MapController _mapController = MapController();
  bool _isSaving = false;
  double _saveProgress = 0;
  List<String> _savedTrails = [];
  String? _localTilesPath;

  @override
  void initState() {
    super.initState();
    _loadSavedTrails();
    _resolveLocalTilesPath();
  }

  Future<void> _resolveLocalTilesPath() async {
    final dir = await getApplicationDocumentsDirectory();
    final path =
        '${dir.path}/offline_tiles/${widget.trailName.replaceAll(' ', '_')}';
    if (mounted) {
      setState(() => _localTilesPath = path);
    }
  }

  Future<void> _loadSavedTrails() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _savedTrails = prefs.getStringList('offline_trails') ?? [];
      });
    }
  }

  Future<void> _saveTilesForOffline() async {
    setState(() {
      _isSaving = true;
      _saveProgress = 0;
    });

    try {
      final dir = await getApplicationDocumentsDirectory();
      final tilesDir = Directory(
        '${dir.path}/offline_tiles/${widget.trailName.replaceAll(' ', '_')}',
      );
      if (!await tilesDir.exists()) {
        await tilesDir.create(recursive: true);
      }

      int totalTiles = 0;
      int downloadedTiles = 0;

      for (int z = 12; z <= 15; z++) {
        final n = 1 << z;
        final xTile = ((widget.longitude + 180.0) / 360.0 * n).floor();
        final latRad = widget.latitude * math.pi / 180.0;
        final yTile =
            ((1.0 -
                        math.log(math.tan(latRad) + 1.0 / math.cos(latRad)) /
                            math.pi) /
                    2.0 *
                    n)
                .floor()
                .clamp(0, n - 1);

        for (int dx = -1; dx <= 1; dx++) {
          for (int dy = -1; dy <= 1; dy++) {
            totalTiles++;
            final tx = (xTile + dx).clamp(0, n - 1);
            final ty = (yTile + dy).clamp(0, n - 1);
            final url = 'https://tile.openstreetmap.org/$z/$tx/$ty.png';
            final file = File('${tilesDir.path}/${z}_${tx}_$ty.png');

            if (!await file.exists()) {
              try {
                final response = await http.get(
                  Uri.parse(url),
                  headers: {'User-Agent': 'TrailMate/1.0'},
                );
                if (response.statusCode == 200) {
                  await file.writeAsBytes(response.bodyBytes);
                }
              } catch (_) {}
            }
            downloadedTiles++;
            if (mounted) {
              setState(() {
                _saveProgress = downloadedTiles / totalTiles;
              });
            }
          }
        }
      }

      final prefs = await SharedPreferences.getInstance();
      final trails = prefs.getStringList('offline_trails') ?? [];
      final entry =
          '${widget.trailName}|${widget.latitude}|${widget.longitude}';
      if (!trails.contains(entry)) {
        trails.add(entry);
        await prefs.setStringList('offline_trails', trails);
      }

      if (mounted) {
        setState(() {
          _isSaving = false;
          _savedTrails = trails;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.offlineMapSaved(widget.trailName),
            ),
            backgroundColor: AppTheme.green600,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.offlineMapSaveError(e.toString()),
            ),
            backgroundColor: AppTheme.red600,
          ),
        );
      }
    }
  }

  bool get _isTrailSaved {
    final entry = '${widget.trailName}|${widget.latitude}|${widget.longitude}';
    return _savedTrails.contains(entry);
  }

  List<LatLng> get _routePoints {
    if (widget.waypoints.isNotEmpty) {
      return widget.waypoints
          .map((w) => LatLng(w.latitude, w.longitude))
          .toList();
    }
    return [];
  }

  LatLng get _center => LatLng(widget.latitude, widget.longitude);

  @override
  Widget build(BuildContext context) {
    final routePoints = _routePoints;
    final hasRoute = routePoints.length >= 2;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trailName),
        actions: [
          if (_isSaving)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    value: _saveProgress,
                    strokeWidth: 2,
                    color: AppTheme.green600,
                  ),
                ),
              ),
            )
          else
            IconButton(
              icon: Icon(
                _isTrailSaved
                    ? Icons.offline_pin
                    : Icons.download_for_offline_outlined,
                color: _isTrailSaved ? AppTheme.green600 : null,
              ),
              onPressed: _isTrailSaved ? null : _saveTilesForOffline,
              tooltip: _isTrailSaved
                  ? AppLocalizations.of(context)!.offlineMapSavedTooltip
                  : AppLocalizations.of(context)!.offlineMapSaveTooltip,
            ),
        ],
      ),
      body: Column(
        children: [
          // Legend bar when route is available
          if (hasRoute)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppTheme.green50,
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.green600,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${routePoints.length} waypoints',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.green800,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  _LegendDot(color: AppTheme.green600, label: 'Start'),
                  const SizedBox(width: 12),
                  _LegendDot(color: AppTheme.red600, label: 'End'),
                ],
              ),
            ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _center,
                initialZoom: 14,
                minZoom: 4,
                maxZoom: 18,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  tileProvider: (_localTilesPath != null && _isTrailSaved)
                      ? OfflineTileProvider(_localTilesPath!)
                      : CancellableNetworkTileProvider(),
                  userAgentPackageName: 'com.trailmate.app',
                ),
                // Trail polyline
                if (hasRoute)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        color: AppTheme.green600,
                        strokeWidth: 4,
                        borderColor: Colors.white,
                        borderStrokeWidth: 2,
                      ),
                    ],
                  ),
                // Markers: start + end when route exists, otherwise single center dot
                MarkerLayer(
                  markers: hasRoute
                      ? [
                          // Start marker (green)
                          Marker(
                            point: routePoints.first,
                            width: 36,
                            height: 36,
                            child: _TrailMarker(
                              color: AppTheme.green600,
                              icon: Icons.play_arrow,
                            ),
                          ),
                          // End marker (red)
                          Marker(
                            point: routePoints.last,
                            width: 36,
                            height: 36,
                            child: _TrailMarker(
                              color: AppTheme.red600,
                              icon: Icons.flag,
                            ),
                          ),
                        ]
                      : [
                          Marker(
                            point: _center,
                            width: 40,
                            height: 40,
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppTheme.green600,
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 3),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.terrain,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                ),
              ],
            ),
          ),
          // Saved trails list
          if (_savedTrails.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppTheme.gray200)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.offlineMapSavedRoutes,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _savedTrails.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final parts = _savedTrails[index].split('|');
                        final name = parts[0];
                        final isCurrent = name == widget.trailName;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isCurrent
                                ? AppTheme.green100
                                : AppTheme.gray100,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isCurrent
                                  ? AppTheme.green600
                                  : AppTheme.gray300,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.offline_pin,
                                size: 14,
                                color: isCurrent
                                    ? AppTheme.green600
                                    : AppTheme.gray500,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                name,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: isCurrent
                                      ? AppTheme.green800
                                      : AppTheme.gray700,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.small(
            heroTag: 'zoomIn',
            backgroundColor: Colors.white,
            onPressed: () {
              final zoom = _mapController.camera.zoom + 1;
              _mapController.move(_mapController.camera.center, zoom);
            },
            child: Icon(Icons.add, color: AppTheme.gray700),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.small(
            heroTag: 'zoomOut',
            backgroundColor: Colors.white,
            onPressed: () {
              final zoom = _mapController.camera.zoom - 1;
              _mapController.move(_mapController.camera.center, zoom);
            },
            child: Icon(Icons.remove, color: AppTheme.gray700),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.small(
            heroTag: 'centerOnTrail',
            backgroundColor: AppTheme.green600,
            onPressed: () {
              _mapController.move(_center, 14);
            },
            child: const Icon(Icons.my_location, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _TrailMarker extends StatelessWidget {
  final Color color;
  final IconData icon;

  const _TrailMarker({required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 11, color: AppTheme.gray600)),
      ],
    );
  }
}
