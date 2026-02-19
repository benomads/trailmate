import 'dart:io';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar_widget.dart';
import '../widgets/custom_badge.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';
import 'trail_details_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<UserProfile> _profileFuture;
  int _userId = 1;
  String? _aiInsights;
  bool _aiInsightsLoading = false;
  List<String> _photoPaths = [];
  final ImagePicker _imagePicker = ImagePicker();
  List<Map<String, dynamic>>? _monthlyStats;

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadPhotos();
    _loadMonthlyStats();
  }

  Future<void> _loadMonthlyStats() async {
    try {
      final stats = await ApiService().getMonthlyStats(_userId);
      if (mounted) setState(() => _monthlyStats = stats);
    } catch (_) {}
  }

  Future<void> _loadPhotos() async {
    final prefs = await SharedPreferences.getInstance();
    final photos = prefs.getStringList('user_photos') ?? [];
    if (mounted) {
      setState(() => _photoPaths = photos);
    }
  }

  Future<void> _savePhotos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('user_photos', _photoPaths);
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );
      if (image != null && mounted) {
        setState(() {
          _photoPaths.add(image.path);
        });
        _savePhotos();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(
                context,
              )!.profilePhotoError(e.toString()),
            ),
          ),
        );
      }
    }
  }

  void _showPhotoGallery() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.gray300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.profileMyPhotos,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.camera_alt),
                            onPressed: () {
                              Navigator.pop(context);
                              _pickPhoto(ImageSource.camera);
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.photo_library),
                            onPressed: () {
                              Navigator.pop(context);
                              _pickPhoto(ImageSource.gallery);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _photoPaths.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.photo_library_outlined,
                                size: 64,
                                color: AppTheme.gray400,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                AppLocalizations.of(context)!.profileNoPhotos,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppTheme.gray500,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                AppLocalizations.of(
                                  context,
                                )!.profileNoPhotosHint,
                                style: TextStyle(color: AppTheme.gray400),
                              ),
                            ],
                          ),
                        )
                      : GridView.builder(
                          controller: scrollController,
                          padding: const EdgeInsets.all(8),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 4,
                                mainAxisSpacing: 4,
                              ),
                          itemCount: _photoPaths.length,
                          itemBuilder: (context, index) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(_photoPaths[index]),
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      color: AppTheme.gray200,
                                      child: const Icon(Icons.broken_image),
                                    ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _loadProfile() {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser != null && currentUser['userId'] != null) {
      _userId = currentUser['userId'];
      _profileFuture = ApiService().getProfile(_userId);
    } else if (currentUser != null && currentUser['email'] != null) {
      _profileFuture = ApiService().getProfileByEmail(currentUser['email']);
    } else {
      // Default to user ID 1 if not logged in
      _userId = 1;
      _profileFuture = ApiService().getProfile(1);
    }
  }

  Future<void> _loadAiInsights(UserProfile profile) async {
    if (_aiInsights != null || _aiInsightsLoading) return;
    setState(() => _aiInsightsLoading = true);
    try {
      final response = await ApiService().aiChat(
        'Based on these hiking stats, give me 3 short personalized insights/tips (each on a new line starting with bullet point). '
        'Stats: ${profile.stats.totalHikes} total hikes, ${profile.stats.totalDistance} km total distance, '
        '${profile.stats.totalElevation} m total elevation, ${profile.stats.hikingDays} hiking days, '
        'experience level: ${profile.experience}. Keep each insight to one sentence.',
        context: 'profile_insights',
      );
      if (mounted) {
        setState(() {
          _aiInsights = response;
          _aiInsightsLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _aiInsights = null;
          _aiInsightsLoading = false;
        });
      }
    }
  }

  Future<void> _navigateToEditProfile(UserProfile profile) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            EditProfileScreen(currentProfile: profile, userId: _userId),
      ),
    );
    if (result == true) {
      setState(() {
        _loadProfile();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserProfile>(
      future: _profileFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 8),
                Text(
                  '${AppLocalizations.of(context)!.errorPrefix}${snapshot.error}',
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _loadProfile();
                    });
                  },
                  child: Text(AppLocalizations.of(context)!.retry),
                ),
              ],
            ),
          );
        } else if (!snapshot.hasData) {
          return const Center(child: Text('No profile data'));
        }

        final user = snapshot.data!;
        return _buildProfileContent(context, user);
      },
    );
  }

  Widget _buildProfileContent(BuildContext context, UserProfile user) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      AvatarWidget(initials: user.avatar, size: 64),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 4),
                            CustomBadge(
                              text: user.experience,
                              backgroundColor: AppTheme.blue100,
                              textColor: AppTheme.blue800,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.green100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                l10n.profileLevel(user.level),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppTheme.green800,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 14,
                                  color: AppTheme.gray500,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  user.location,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.profileMemberSince(user.memberSince),
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(user.bio, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _navigateToEditProfile(user),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            side: BorderSide(color: AppTheme.gray300),
                          ),
                          icon: const Icon(Icons.edit, size: 16),
                          label: Text(l10n.profileEditButton),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SettingsScreen(),
                              ),
                            );
                            if (result == 'edit_profile') {
                              _navigateToEditProfile(user);
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            side: BorderSide(color: AppTheme.gray300),
                          ),
                          icon: const Icon(Icons.settings, size: 16),
                          label: Text(l10n.profileSettingsButton),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showPhotoGallery,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            side: BorderSide(color: AppTheme.gray300),
                          ),
                          icon: const Icon(Icons.photo, size: 16),
                          label: Text(
                            '${l10n.profilePhotos}${_photoPaths.isNotEmpty ? ' (${_photoPaths.length})' : ''}',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Statistics
          Text(
            l10n.profileStats,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: _StatItem(
                      icon: Icons.terrain,
                      value: '${user.stats.totalHikes}',
                      label: l10n.profileHikes,
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      icon: Icons.straighten,
                      value: '${user.stats.totalDistance} km',
                      label: l10n.profileDistance,
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      icon: Icons.trending_up,
                      value: '${user.stats.totalElevation} m',
                      label: l10n.profileElevation,
                    ),
                  ),
                  Expanded(
                    child: _StatItem(
                      icon: Icons.calendar_today,
                      value: '${user.stats.hikingDays}',
                      label: l10n.profileDays,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Charts
          if (_monthlyStats != null && _monthlyStats!.isNotEmpty) ...[
            Text(
              l10n.profileActivity,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            _buildHikesChart(context),
            const SizedBox(height: 16),
            _buildDistanceChart(context),
            const SizedBox(height: 24),
          ],

          // 2024 Goals
          Text(
            l10n.profileGoals,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ...user.goals.map((goal) => _GoalCard(goal: goal)),
          const SizedBox(height: 24),

          // Recent Hikes
          Text(
            l10n.profileRecentHikes,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          ...user.recentHikes.map((hike) => _RecentHikeCard(hike: hike)),
          const SizedBox(height: 24),

          // Achievements
          Text(
            l10n.profileAchievements,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: user.achievements
                    .map(
                      (achievement) =>
                          _AchievementBadge(achievement: achievement),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Favorite Trail
          Text(
            l10n.profileFavoriteTrail,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.green100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.favorite,
                      color: AppTheme.green600,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.favoriteTrail,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.profileVisited(user.favoriteTrailVisits),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const TrailDetailsScreen(trailId: 1),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: BorderSide(color: AppTheme.gray300),
                    ),
                    child: Text(l10n.profileVisit),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // AI Insights
          _buildAiInsights(context, user),
        ],
      ),
    );
  }

  String _formatMonth(String yearMonth) {
    final parts = yearMonth.split('-');
    if (parts.length < 2) return yearMonth;
    final year = int.tryParse(parts[0]) ?? DateTime.now().year;
    final month = int.tryParse(parts[1]) ?? 1;
    try {
      return DateFormat.MMM().format(DateTime(year, month, 1));
    } catch (_) {
      return parts[1];
    }
  }

  Widget _buildHikesChart(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stats = _monthlyStats!;
    final maxHikes = stats.fold<double>(0, (prev, s) {
      final v = (s['hikes'] as num?)?.toDouble() ?? 0;
      return v > prev ? v : prev;
    });

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bar_chart, size: 18, color: AppTheme.green600),
                const SizedBox(width: 8),
                Text(
                  l10n.profileHikesMonthly,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (maxHikes + 2).ceilToDouble(),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          l10n.profileHikesTooltip(rod.toY.toInt()),
                          const TextStyle(color: Colors.white, fontSize: 12),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= stats.length)
                            return const SizedBox.shrink();
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              _formatMonth(stats[idx]['month'] ?? ''),
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.gray500,
                              ),
                            ),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          if (value == value.roundToDouble()) {
                            return Text(
                              value.toInt().toString(),
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.gray500,
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    getDrawingHorizontalLine: (value) =>
                        FlLine(color: AppTheme.gray200, strokeWidth: 1),
                  ),
                  barGroups: List.generate(stats.length, (i) {
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: (stats[i]['hikes'] as num?)?.toDouble() ?? 0,
                          color: AppTheme.green600,
                          width: 20,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(4),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDistanceChart(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stats = _monthlyStats!;

    // Calculate cumulative distance
    List<double> cumulative = [];
    double sum = 0;
    for (final s in stats) {
      sum += (s['distance'] as num?)?.toDouble() ?? 0;
      cumulative.add(sum);
    }

    final maxY = cumulative.isEmpty
        ? 10.0
        : (cumulative.last * 1.2).ceilToDouble();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.show_chart, size: 18, color: AppTheme.green600),
                const SizedBox(width: 8),
                Text(
                  l10n.profileDistanceCumulative,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (spots) {
                        return spots.map((spot) {
                          return LineTooltipItem(
                            l10n.profileDistanceTooltip(
                              spot.y.toStringAsFixed(1),
                            ),
                            const TextStyle(color: Colors.white, fontSize: 12),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) =>
                        FlLine(color: AppTheme.gray200, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= stats.length)
                            return const SizedBox.shrink();
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              _formatMonth(stats[idx]['month'] ?? ''),
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.gray500,
                              ),
                            ),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 36,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              fontSize: 10,
                              color: AppTheme.gray500,
                            ),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: (stats.length - 1).toDouble(),
                  minY: 0,
                  maxY: maxY,
                  lineBarsData: [
                    LineChartBarData(
                      spots: List.generate(
                        cumulative.length,
                        (i) => FlSpot(i.toDouble(), cumulative[i]),
                      ),
                      isCurved: true,
                      color: AppTheme.green600,
                      barWidth: 3,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, bar, index) =>
                            FlDotCirclePainter(
                              radius: 4,
                              color: AppTheme.green600,
                              strokeWidth: 2,
                              strokeColor: Colors.white,
                            ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppTheme.green600.withOpacity(0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAiInsights(BuildContext context, UserProfile user) {
    final l10n = AppLocalizations.of(context)!;
    // Trigger loading on first display
    if (_aiInsights == null && !_aiInsightsLoading) {
      Future.microtask(() => _loadAiInsights(user));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.purple50, AppTheme.blue50],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AppTheme.purple600, size: 20),
              const SizedBox(width: 8),
              Text(
                l10n.profileAiInsights,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Spacer(),
              if (!_aiInsightsLoading)
                GestureDetector(
                  onTap: () {
                    _aiInsights = null;
                    _loadAiInsights(user);
                  },
                  child: Icon(
                    Icons.refresh,
                    size: 18,
                    color: AppTheme.purple600,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (_aiInsightsLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else if (_aiInsights != null)
            Text(_aiInsights!, style: Theme.of(context).textTheme.bodyMedium)
          else
            Text(
              l10n.profileAiInsightRefreshHint,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.gray500),
            ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: AppTheme.green600),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(color: AppTheme.green600),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _GoalCard extends StatelessWidget {
  final Goal goal;

  const _GoalCard({required this.goal});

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
                    goal.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${goal.progress.toInt()}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.green600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearPercentIndicator(
              padding: EdgeInsets.zero,
              lineHeight: 8,
              percent: goal.progress / 100,
              backgroundColor: AppTheme.gray200,
              progressColor: AppTheme.green600,
              barRadius: const Radius.circular(4),
            ),
            const SizedBox(height: 8),
            Text(
              '${goal.current} / ${goal.target}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentHikeCard extends StatelessWidget {
  final RecentHike hike;

  const _RecentHikeCard({required this.hike});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
                    hike.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                Text(
                  hike.date,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.gray500),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.straighten, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  hike.distance,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 12),
                Icon(Icons.access_time, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  hike.duration,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 12),
                Icon(Icons.trending_up, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  '${hike.elevation}m',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.photo, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  l10n.profileHikePhotosCount(hike.photos),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 12),
                Icon(Icons.people, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  hike.partners.join(', '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(hike.name),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikeDate(hike.date),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikeDistanceLabel(hike.distance),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikeTimeLabel(hike.duration),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikeElevationLabel(
                            hike.elevation,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikePhotosLabel(hike.photos),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(
                            context,
                          )!.profileHikePartnersLabel(
                            hike.partners.join(', '),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(AppLocalizations.of(context)!.close),
                      ),
                    ],
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black,
                side: BorderSide(color: AppTheme.gray300),
              ),
              child: Text(l10n.profileHikeDetails),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final Achievement achievement;

  const _AchievementBadge({required this.achievement});

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'mountain':
        return Icons.terrain;
      case 'leaf':
        return Icons.eco;
      case 'shield':
        return Icons.shield;
      case 'users':
        return Icons.people;
      case 'camera':
        return Icons.camera_alt;
      case 'flag':
        return Icons.flag;
      case 'sunrise':
        return Icons.wb_sunny;
      default:
        return Icons.star;
    }
  }

  String _getProgressText(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const maxLevel = 3;
    if (achievement.level >= maxLevel) return l10n.profileMaxLevel;
    final nextLevel = achievement.level + 1;
    return l10n.profileNextLevel(
      achievement.level,
      maxLevel,
      nextLevel,
    );
  }

  void _showDetails(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(_getIcon(achievement.icon), color: AppTheme.green600),
            const SizedBox(width: 8),
            Expanded(child: Text(achievement.name)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              achievement.earned ? l10n.profileEarned : l10n.profileNotEarned,
              style: TextStyle(
                color: achievement.earned
                    ? AppTheme.green600
                    : AppTheme.gray500,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Text(_getProgressText(context)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: achievement.level / 3,
                backgroundColor: AppTheme.gray200,
                valueColor: AlwaysStoppedAnimation<Color>(AppTheme.green600),
                minHeight: 8,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDetails(context),
      child: Opacity(
        opacity: achievement.earned ? 1.0 : 0.4,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: achievement.earned
                    ? AppTheme.green100
                    : AppTheme.gray100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getIcon(achievement.icon),
                color: achievement.earned
                    ? AppTheme.green600
                    : AppTheme.gray400,
                size: 28,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: 70,
              child: Text(
                achievement.name,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(
                context,
              )!.profileLevel(achievement.level),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: achievement.earned
                    ? AppTheme.green600
                    : AppTheme.gray400,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
