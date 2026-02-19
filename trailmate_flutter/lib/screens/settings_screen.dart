import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../services/api_service.dart';
import '../providers/locale_provider.dart';
import 'activity_history_screen.dart';
import 'help_center_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  bool _darkMode = false;
  String _distanceUnit = 'km';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) {
      setState(() => _isLoading = false);
      return;
    }
    try {
      final settings = await ApiService().getSettings(currentUser['userId']);
      if (mounted) {
        final langRaw = settings['language'];
        // Migrate old display-name format to locale code
        String langCode = _displayNameToCode(langRaw);
        setState(() {
          _distanceUnit = settings['distanceUnit'] ?? 'km';
          _darkMode = settings['darkMode'] ?? false;
          _notificationsEnabled = settings['notificationsEnabled'] ?? true;
          _locationEnabled = settings['locationEnabled'] ?? true;
          _isLoading = false;
        });
        // Sync locale provider with saved language
        if (!mounted) return;
        context.read<LocaleProvider>().setLocale(Locale(langCode));
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _displayNameToCode(dynamic raw) {
    if (raw == null) return 'kk';
    switch (raw.toString()) {
      case 'Русский':
        return 'ru';
      case 'English':
        return 'en';
      case 'Қазақша':
        return 'kk';
      default:
        // Already a code or unknown — keep as-is if valid
        final s = raw.toString();
        if (s == 'ru' || s == 'en' || s == 'kk') return s;
        return 'kk';
    }
  }

  Future<void> _saveSettings({String? langCode}) async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) return;
    final code = langCode ?? context.read<LocaleProvider>().locale.languageCode;
    try {
      await ApiService().updateSettings(
        userId: currentUser['userId'],
        distanceUnit: _distanceUnit,
        language: code,
        darkMode: _darkMode,
        notificationsEnabled: _notificationsEnabled,
        locationEnabled: _locationEnabled,
      );
    } catch (e) {
      // silently fail
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = context.watch<LocaleProvider>().locale.languageCode;
    final langDisplay = currentLocale == 'ru'
        ? l10n.langRussian
        : currentLocale == 'en'
        ? l10n.langEnglish
        : l10n.langKazakh;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.settingsTitle),
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsTitle),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          _buildSectionHeader(l10n.settingsAccount),
          _buildListTile(
            icon: Icons.person_outline,
            title: l10n.settingsEditProfile,
            onTap: () => Navigator.pop(context, 'edit_profile'),
          ),
          _buildListTile(
            icon: Icons.lock_outline,
            title: l10n.settingsChangePassword,
            onTap: () => _showChangePasswordDialog(l10n),
          ),
          _buildListTile(
            icon: Icons.email_outlined,
            title: l10n.settingsChangeEmail,
            onTap: () => _showChangeEmailDialog(l10n),
          ),

          _buildSectionHeader(l10n.settingsPreferences),
          SwitchListTile(
            secondary: Icon(
              Icons.notifications_outlined,
              color: AppTheme.gray600,
            ),
            title: Text(l10n.settingsPushNotifications),
            subtitle: Text(l10n.settingsPushNotificationsSubtitle),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() => _notificationsEnabled = value);
              _saveSettings();
            },
            activeColor: AppTheme.primary,
          ),
          SwitchListTile(
            secondary: Icon(
              Icons.location_on_outlined,
              color: AppTheme.gray600,
            ),
            title: Text(l10n.settingsLocationServices),
            subtitle: Text(l10n.settingsLocationServicesSubtitle),
            value: _locationEnabled,
            onChanged: (value) {
              setState(() => _locationEnabled = value);
              _saveSettings();
            },
            activeColor: AppTheme.primary,
          ),
          SwitchListTile(
            secondary: Icon(Icons.dark_mode_outlined, color: AppTheme.gray600),
            title: Text(l10n.settingsDarkMode),
            subtitle: Text(l10n.settingsDarkModeSubtitle),
            value: _darkMode,
            onChanged: (value) {
              setState(() => _darkMode = value);
              _saveSettings();
            },
            activeColor: AppTheme.primary,
          ),

          _buildSectionHeader(l10n.settingsUnitsLanguage),
          ListTile(
            leading: Icon(Icons.straighten, color: AppTheme.gray600),
            title: Text(l10n.settingsDistanceUnit),
            subtitle: Text(
              _distanceUnit == 'km'
                  ? l10n.settingsDistanceKm
                  : l10n.settingsDistanceMi,
            ),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'km', label: Text('km')),
                ButtonSegment(value: 'mi', label: Text('mi')),
              ],
              selected: {_distanceUnit},
              onSelectionChanged: (value) {
                setState(() => _distanceUnit = value.first);
                _saveSettings();
              },
            ),
          ),
          ListTile(
            leading: Icon(Icons.language, color: AppTheme.gray600),
            title: Text(l10n.settingsLanguage),
            subtitle: Text(langDisplay),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showLanguageDialog(l10n),
          ),

          _buildSectionHeader(l10n.settingsPrivacySecurity),
          _buildListTile(
            icon: Icons.visibility_outlined,
            title: l10n.settingsProfileVisibility,
            subtitle: l10n.settingsProfileVisibilitySubtitle,
            onTap: () => _showVisibilityDialog(l10n),
          ),
          _buildListTile(
            icon: Icons.history,
            title: l10n.settingsActivityHistory,
            subtitle: l10n.settingsActivityHistorySubtitle,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ActivityHistoryScreen(),
                ),
              );
            },
          ),
          _buildListTile(
            icon: Icons.download_outlined,
            title: l10n.settingsDownloadData,
            onTap: () => _showDataDownloadDialog(l10n),
          ),

          _buildSectionHeader(l10n.settingsSupport),
          _buildListTile(
            icon: Icons.help_outline,
            title: l10n.settingsHelpCenter,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpCenterScreen(),
                ),
              );
            },
          ),
          _buildListTile(
            icon: Icons.feedback_outlined,
            title: l10n.settingsSendFeedback,
            onTap: () => _showFeedbackDialog(l10n),
          ),
          _buildListTile(
            icon: Icons.info_outline,
            title: l10n.settingsAbout,
            subtitle: l10n.settingsVersion,
            onTap: () => _showAboutDialog(),
          ),

          _buildSectionHeader(''),
          Padding(
            padding: const EdgeInsets.all(16),
            child: OutlinedButton.icon(
              onPressed: () => _showLogoutDialog(l10n),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              icon: const Icon(Icons.logout),
              label: Text(l10n.settingsLogout),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: AppTheme.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.gray600),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showChangePasswordDialog(AppLocalizations l10n) {
    final currentController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsChangePasswordTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.settingsCurrentPassword,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: newController,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.settingsPasswordNew),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: confirmController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.settingsPasswordConfirm,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              if (newController.text != confirmController.text) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.settingsPasswordMismatch),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }
              if (newController.text.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.settingsPasswordMin),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }
              final currentUser = ApiService().getCurrentUser();
              if (currentUser == null) return;
              try {
                await ApiService().changePassword(
                  userId: currentUser['userId'],
                  oldPassword: currentController.text,
                  newPassword: newController.text,
                );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsPasswordChanged),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${l10n.error}: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: Text(l10n.settingsUpdate),
          ),
        ],
      ),
    );
  }

  void _showChangeEmailDialog(AppLocalizations l10n) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsChangeEmailTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(labelText: l10n.settingsNewEmail),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.settingsConfirmPasswordLabel,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final currentUser = ApiService().getCurrentUser();
              if (currentUser == null) return;
              try {
                await ApiService().changeEmail(
                  userId: currentUser['userId'],
                  newEmail: emailController.text,
                  password: passwordController.text,
                );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsEmailChanged),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${l10n.error}: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: Text(l10n.settingsUpdate),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(AppLocalizations l10n) {
    final localeProvider = context.read<LocaleProvider>();
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.settingsSelectLanguage),
        children: [
          _buildLanguageOption(ctx, localeProvider, 'ru', l10n.langRussian),
          _buildLanguageOption(ctx, localeProvider, 'en', l10n.langEnglish),
          _buildLanguageOption(ctx, localeProvider, 'kk', l10n.langKazakh),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext ctx,
    LocaleProvider localeProvider,
    String code,
    String name,
  ) {
    final isSelected = localeProvider.locale.languageCode == code;
    return SimpleDialogOption(
      onPressed: () {
        localeProvider.setLocale(Locale(code));
        _saveSettings(langCode: code);
        Navigator.pop(ctx);
      },
      child: Row(
        children: [
          if (isSelected)
            Icon(Icons.check, color: AppTheme.primary)
          else
            const SizedBox(width: 24),
          const SizedBox(width: 12),
          Text(name),
        ],
      ),
    );
  }

  void _showVisibilityDialog(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.settingsProfileVisibilityTitle),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.settingsVisibilityEveryone),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.settingsVisibilityFriends),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.settingsVisibilityPrivate),
          ),
        ],
      ),
    );
  }

  void _showDataDownloadDialog(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsDataDownloadTitle),
        content: Text(l10n.settingsDataDownloadContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final currentUser = ApiService().getCurrentUser();
              if (currentUser == null) return;

              try {
                final profile = await ApiService().getProfile(
                  currentUser['userId'],
                );
                final history = await ApiService().getHikingHistory(
                  currentUser['userId'],
                );
                final settings = await ApiService().getSettings(
                  currentUser['userId'],
                );

                final buffer = StringBuffer();
                buffer.writeln('=== TrailMate Data Export ===\n');
                buffer.writeln('Profile:');
                buffer.writeln('  Name: ${profile.name}');
                buffer.writeln('  Experience: ${profile.experience}');
                buffer.writeln('  Location: ${profile.location}');
                buffer.writeln('  Bio: ${profile.bio}');
                buffer.writeln('  Member since: ${profile.memberSince}');
                buffer.writeln('\nStats:');
                buffer.writeln('  Total hikes: ${profile.stats.totalHikes}');
                buffer.writeln(
                  '  Total distance: ${profile.stats.totalDistance} km',
                );
                buffer.writeln(
                  '  Total elevation: ${profile.stats.totalElevation} m',
                );
                buffer.writeln('  Hiking days: ${profile.stats.hikingDays}');
                buffer.writeln('\nHiking History (${history.length} entries):');
                for (final h in history) {
                  buffer.writeln(
                    '  - ${h['trailName']} on ${h['date']}: ${h['distance']}, ${h['duration']}',
                  );
                }
                buffer.writeln('\nSettings:');
                buffer.writeln('  Language: ${settings['language']}');
                buffer.writeln('  Distance unit: ${settings['distanceUnit']}');
                buffer.writeln('  Dark mode: ${settings['darkMode']}');
                buffer.writeln(
                  '  Notifications: ${settings['notificationsEnabled']}',
                );

                final uri = Uri(
                  scheme: 'mailto',
                  path: currentUser['email'] ?? '',
                  query:
                      'subject=TrailMate Data Export&body=${Uri.encodeComponent(buffer.toString())}',
                );
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                } else {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.settingsDataExportNoEmail)),
                    );
                  }
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.settingsDataExportError(e.toString())),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: Text(l10n.settingsDataExportEmail),
          ),
        ],
      ),
    );
  }

  void _showFeedbackDialog(AppLocalizations l10n) {
    final feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsFeedbackTitle),
        content: TextField(
          controller: feedbackController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: l10n.settingsFeedbackHint,
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          OutlinedButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final uri = Uri(
                scheme: 'mailto',
                path: 'support@trailmate.app',
                query:
                    'subject=TrailMate Feedback&body=${Uri.encodeComponent(feedbackController.text)}',
              );
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri);
              }
            },
            child: Text(l10n.settingsFeedbackSendEmail),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.settingsFeedbackThankYou),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text(l10n.settingsFeedbackSubmit),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'TrailMate',
      applicationVersion: '1.0.0',
      applicationIcon: Icon(Icons.terrain, size: 48, color: AppTheme.primary),
      children: [
        const Text(
          'Your hiking companion app for discovering trails, finding partners, and exploring nature.',
        ),
      ],
    );
  }

  void _showLogoutDialog(AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsSignOutTitle),
        content: Text(l10n.settingsSignOutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              ApiService().logout();
              Navigator.pop(dialogContext);
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/auth', (route) => false);
            },
            child: Text(l10n.settingsSignOut),
          ),
        ],
      ),
    );
  }
}
