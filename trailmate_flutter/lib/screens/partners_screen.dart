import 'package:flutter/material.dart';

import 'package:trailmate_flutter/l10n/app_localizations.dart';
import '../models/partner.dart';
import '../models/group_hike.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar_widget.dart';
import 'chat_screen.dart';
import 'create_trip_screen.dart';

class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key});

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
  late Future<List<Partner>> _partnersFuture;
  late Future<List<GroupHike>> _groupHikesFuture;
  UserProfile? _currentUserProfile;

  @override
  void initState() {
    super.initState();
    _partnersFuture = ApiService().getPartners();
    _groupHikesFuture = ApiService().getGroupHikes();
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    final cu = ApiService().getCurrentUser();
    if (cu != null) {
      final uid = cu['userId'] as int?;
      if (uid != null) {
        ApiService().getProfile(uid).then((p) {
          if (mounted) setState(() => _currentUserProfile = p);
        }).catchError((_) {});
      }
    }
  }

  void _showSearchDialog() {
    final l10n = AppLocalizations.of(context)!;
    final locationController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.partnersSearchTitle),
        content: TextField(
          controller: locationController,
          decoration: InputDecoration(
            labelText: l10n.partnersLocationLabel,
            hintText: l10n.partnersLocationHint,
            prefixIcon: const Icon(Icons.location_on),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              if (locationController.text.trim().isNotEmpty) {
                setState(() {
                  _partnersFuture = ApiService().searchPartners(
                    locationController.text.trim(),
                  );
                });
              }
            },
            child: Text(l10n.partnersSearchButton),
          ),
        ],
      ),
    );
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
              l10n.partnersFilterExp,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text(l10n.partnersAll),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _partnersFuture = ApiService().getPartners();
                });
              },
            ),
            ListTile(
              title: Text(l10n.partnersBeginner),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _partnersFuture = ApiService().getPartners().then(
                    (partners) => partners
                        .where((p) => p.experience == 'Beginner')
                        .toList(),
                  );
                });
              },
            ),
            ListTile(
              title: Text(l10n.partnersIntermediate),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _partnersFuture = ApiService().getPartners().then(
                    (partners) => partners
                        .where((p) => p.experience == 'Intermediate')
                        .toList(),
                  );
                });
              },
            ),
            ListTile(
              title: Text(l10n.partnersAdvanced),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _partnersFuture = ApiService().getPartners().then(
                    (partners) => partners
                        .where((p) => p.experience == 'Advanced')
                        .toList(),
                  );
                });
              },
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
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI Partner Selection Header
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
                      l10n.partnersAiMatch,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.partnersAiMatchSubtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _showSearchDialog(),
                    icon: const Icon(Icons.search, size: 18),
                    label: Text(l10n.partnersFindNew),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Recommended Partners Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.partnersHeading,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _showFilterSheet(),
                icon: const Icon(Icons.tune, size: 16),
                label: Text(l10n.filter),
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

          // Partners List from API
          FutureBuilder<List<Partner>>(
            future: _partnersFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                  child: Text('${l10n.errorPrefix}${snapshot.error}'),
                );
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text(l10n.partnersNoFound));
              }
              return Column(
                children: snapshot.data!
                    .map((partner) => _PartnerCard(partner: partner))
                    .toList(),
              );
            },
          ),

          const SizedBox(height: 24),

          // Upcoming Group Hikes
          Text(
            l10n.partnersUpcomingHikes,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),

          // Group Hikes from API
          FutureBuilder<List<GroupHike>>(
            future: _groupHikesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(
                  child: Text('${l10n.errorPrefix}${snapshot.error}'),
                );
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text(l10n.partnersNoFound));
              }
              return Column(
                children: snapshot.data!
                    .map((groupHike) => _GroupHikeCard(groupHike: groupHike))
                    .toList(),
              );
            },
          ),
        ],
      ),
    ),
    floatingActionButton: (_currentUserProfile?.verified == true)
        ? FloatingActionButton.extended(
            onPressed: () async {
              final created = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateTripScreen(),
                ),
              );
              if (created == true) {
                setState(() {
                  _groupHikesFuture = ApiService().getGroupHikes();
                });
              }
            },
            icon: const Icon(Icons.add),
            label: Text(l10n.addTripButton),
          )
        : null,
  );
  }
}

class _PartnerCard extends StatelessWidget {
  final Partner partner;

  const _PartnerCard({required this.partner});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AvatarWidget(initials: partner.avatar, size: 48),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            partner.name,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          if (partner.verified) ...[
                            const SizedBox(width: 4),
                            Icon(
                              Icons.verified,
                              size: 16,
                              color: AppTheme.blue600,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            size: 14,
                            color: AppTheme.gray500,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            partner.location,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppTheme.gray600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.green50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${partner.compatibility}%',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.green700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Bio
            Text(
              partner.bio,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.gray700,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),

            // Stats Row
            Row(
              children: [
                Icon(Icons.star, size: 14, color: AppTheme.yellow500),
                const SizedBox(width: 4),
                Text(
                  partner.rating.toStringAsFixed(1),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 16),
                Icon(Icons.terrain, size: 14, color: AppTheme.gray500),
                const SizedBox(width: 4),
                Text(
                  l10n.partnersHikesCount(partner.hikeCount),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppTheme.gray600),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.purple50,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    l10n.partnersLevel(partner.level),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.purple600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Interests
            Text(
              l10n.partnersInterests,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: partner.interests
                  .map(
                    (interest) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.gray300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        interest,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(fontSize: 11),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),

            // Upcoming Hikes
            if (partner.upcomingHikes.isNotEmpty) ...[
              Text(
                l10n.partnersUpcomingHikes,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              ...partner.upcomingHikes.map(
                (hike) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(Icons.circle, size: 6, color: AppTheme.gray500),
                      const SizedBox(width: 8),
                      Text(
                        hike,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.gray700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Last Active
            Text(
              l10n.partnersLastActive(partner.lastActive),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.gray500,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChatScreen(
                            partnerId: partner.id,
                            partnerName: partner.name,
                            partnerAvatar: partner.avatar.isNotEmpty
                                ? partner.avatar
                                : partner.name[0],
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.chat_bubble_outline, size: 18),
                    label: Text(l10n.partnersChat),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final currentUser = ApiService().getCurrentUser();
                      if (currentUser != null) {
                        try {
                          await ApiService().sendMessage(
                            currentUser['userId'],
                            partner.id,
                            l10n.partnersConnectMessage,
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(l10n.partnersMsgSent),
                                backgroundColor: Colors.green,
                              ),
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChatScreen(
                                  partnerId: partner.id,
                                  partnerName: partner.name,
                                  partnerAvatar: partner.avatar.isNotEmpty
                                      ? partner.avatar
                                      : partner.name[0],
                                ),
                              ),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${l10n.errorPrefix}$e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.partnersLoginRequired)),
                        );
                      }
                    },
                    icon: const Icon(Icons.person_add_outlined, size: 18),
                    label: Text(l10n.partnersConnect),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: BorderSide(color: AppTheme.gray300),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupHikeCard extends StatelessWidget {
  final GroupHike groupHike;

  const _GroupHikeCard({required this.groupHike});

  String _translateDifficulty(BuildContext context, String difficulty) {
    final l10n = AppLocalizations.of(context)!;
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return l10n.discoverEasy;
      case 'hard':
        return l10n.discoverHard;
      default:
        return l10n.discoverModerate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        groupHike.title,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: AppTheme.gray500,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            groupHike.date,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppTheme.gray600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.getDifficultyColor(groupHike.difficulty),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _translateDifficulty(context, groupHike.difficulty),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.getDifficultyTextColor(
                        groupHike.difficulty,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Organizer Info
            Row(
              children: [
                AvatarWidget(initials: groupHike.organizerAvatar, size: 32),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.partnersOrganizer(groupHike.organizer),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, size: 12, color: AppTheme.yellow500),
                          const SizedBox(width: 4),
                          Text(
                            groupHike.organizerRating.toStringAsFixed(1),
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Spots Available
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: groupHike.spotsAvailable <= 3
                    ? AppTheme.orange50
                    : AppTheme.green50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.people,
                    size: 16,
                    color: groupHike.spotsAvailable <= 3
                        ? AppTheme.orange600
                        : AppTheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l10n.partnersSpotsLeft(groupHike.spotsAvailable),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: groupHike.spotsAvailable <= 3
                          ? AppTheme.orange600
                          : AppTheme.green700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Join Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  try {
                    await ApiService().joinGroupHike(groupHike.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.partnersJoinSuccess),
                          backgroundColor: Colors.green,
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${l10n.errorPrefix}$e'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  }
                },
                child: Text(l10n.partnersJoin),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
