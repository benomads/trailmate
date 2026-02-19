import 'package:flutter/material.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';

import '../services/api_service.dart';
import '../theme/app_theme.dart';

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  List<Map<String, dynamic>> _history = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) {
      setState(() {
        _isLoading = false;
        _error = 'Not logged in';
      });
      return;
    }

    try {
      final history = await ApiService().getHikingHistory(
        currentUser['userId'],
      );
      setState(() {
        _history = history;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.activityTitle),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          if (_isLoading)
            return const Center(child: CircularProgressIndicator());
          if (_error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48, color: AppTheme.gray400),
                  const SizedBox(height: 16),
                  Text(_error!, style: TextStyle(color: AppTheme.gray500)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _isLoading = true;
                        _error = null;
                      });
                      _loadHistory();
                    },
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }
          if (_history.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.hiking, size: 64, color: AppTheme.gray400),
                  const SizedBox(height: 16),
                  Text(
                    l10n.activityNoHistory,
                    style: TextStyle(fontSize: 18, color: AppTheme.gray500),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.activityNoHistoryHint,
                    style: TextStyle(color: AppTheme.gray400),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: _loadHistory,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _history.length,
              itemBuilder: (context, index) {
                final hike = _history[index];
                return _HikeHistoryCard(hike: hike);
              },
            ),
          );
        },
      ),
    );
  }
}

class _HikeHistoryCard extends StatelessWidget {
  final Map<String, dynamic> hike;

  const _HikeHistoryCard({required this.hike});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    hike['trailName'] ?? 'Unknown Trail',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.green100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    hike['date'] ?? '',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.green800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatChip(
                  icon: Icons.straighten,
                  value: hike['distance']?.toString() ?? '0',
                  label: 'km',
                ),
                const SizedBox(width: 16),
                _StatChip(
                  icon: Icons.timer_outlined,
                  value: hike['duration']?.toString() ?? '0',
                  label: '',
                ),
                const SizedBox(width: 16),
                _StatChip(
                  icon: Icons.trending_up,
                  value: '${hike['elevation'] ?? 0}',
                  label: 'm',
                ),
                if ((hike['photos'] ?? 0) > 0) ...[
                  const SizedBox(width: 16),
                  _StatChip(
                    icon: Icons.photo_camera,
                    value: '${hike['photos']}',
                    label: 'photos',
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatChip({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppTheme.gray500),
        const SizedBox(width: 4),
        Text(
          '$value $label'.trim(),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
