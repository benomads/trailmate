import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;
import 'package:firebase_core/firebase_core.dart';
import 'package:trailmate_flutter/l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'screens/discover_screen.dart';
import 'screens/partners_screen.dart';
import 'screens/ai_navigator_screen.dart';
import 'screens/shop_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/search_screen.dart';
import 'screens/conversations_screen.dart';
import 'services/api_service.dart';
import 'providers/locale_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeProvider = LocaleProvider();
  await localeProvider.loadSavedLocale();
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase not configured yet — social login will show error
  }
  runApp(
    ChangeNotifierProvider.value(
      value: localeProvider,
      child: const TrailMateApp(),
    ),
  );
}

class TrailMateApp extends StatelessWidget {
  const TrailMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>().locale;
    return MaterialApp(
      title: 'TrailMate',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const AuthWrapper(),
      routes: {'/auth': (ctx) => const AuthWrapper()},
    );
  }
}

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isAuthenticated = false;
  bool _showLogin = true;

  void _handleLoginSuccess() {
    setState(() {
      _isAuthenticated = true;
    });
  }

  void _switchToRegister() {
    setState(() {
      _showLogin = false;
    });
  }

  void _switchToLogin() {
    setState(() {
      _showLogin = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAuthenticated) {
      if (_showLogin) {
        return LoginScreen(
          onLoginSuccess: _handleLoginSuccess,
          onSwitchToRegister: _switchToRegister,
        );
      } else {
        return RegisterScreen(onSwitchToLogin: _switchToLogin);
      }
    }

    return const MainScreen();
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  int _unreadCount = 0;

  final List<Widget> _screens = const [
    DiscoverScreen(),
    PartnersScreen(),
    AINavigatorScreen(),
    ShopScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _refreshUnreadCount();
  }

  Future<void> _refreshUnreadCount() async {
    final currentUser = ApiService().getCurrentUser();
    if (currentUser == null) return;
    try {
      final count = await ApiService().getUnreadMessageCount(
        currentUser['userId'],
      );
      if (mounted) {
        setState(() => _unreadCount = count);
      }
    } catch (_) {}
    // Refresh every 30 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) _refreshUnreadCount();
    });
  }

  void _showLanguageSelector() {
    final localeProvider = context.read<LocaleProvider>();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.selectLanguage,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              _buildLanguageOption(ctx, localeProvider, 'ru', 'Русский'),
              _buildLanguageOption(ctx, localeProvider, 'en', 'English'),
              _buildLanguageOption(ctx, localeProvider, 'kk', 'Қазақша'),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext ctx,
    LocaleProvider localeProvider,
    String code,
    String name,
  ) {
    final isSelected = localeProvider.locale.languageCode == code;
    return ListTile(
      leading: Icon(
        isSelected ? Icons.check_circle : Icons.circle_outlined,
        color: isSelected ? AppTheme.primary : AppTheme.gray400,
      ),
      title: Text(name),
      onTap: () {
        localeProvider.setLocale(Locale(code));
        final currentUser = ApiService().getCurrentUser();
        if (currentUser != null) {
          ApiService().updateSettings(
            userId: currentUser['userId'],
            language: code,
          );
        }
        Navigator.pop(ctx);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.location_on, color: AppTheme.green600, size: 20),
            const SizedBox(width: 6),
            const Text(
              'TrailMate',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.gray200,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'AI',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.gray700,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language, size: 20),
            onPressed: _showLanguageSelector,
          ),
          IconButton(
            icon: const Icon(Icons.search, size: 20),
            onPressed: () {
              showSearch(
                context: context,
                delegate: TrailMateSearchDelegate(
                  AppLocalizations.of(context)!.searchHint,
                ),
              );
            },
          ),
          badges.Badge(
            showBadge: _unreadCount > 0,
            badgeContent: Text(
              _unreadCount > 9 ? '9+' : _unreadCount.toString(),
              style: const TextStyle(color: Colors.white, fontSize: 10),
            ),
            badgeStyle: badges.BadgeStyle(
              badgeColor: AppTheme.red600,
              padding: const EdgeInsets.all(4),
            ),
            position: badges.BadgePosition.topEnd(top: 8, end: 8),
            child: IconButton(
              icon: const Icon(Icons.notifications_outlined, size: 20),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ConversationsScreen(),
                  ),
                );
                _refreshUnreadCount();
              },
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppTheme.gray200, width: 1)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                _buildNavItem(0, Icons.explore_outlined, l10n.navDiscover),
                _buildNavItem(1, Icons.people_outline, l10n.navFriends),
                _buildNavItem(2, Icons.smart_toy_outlined, l10n.navAiGuide),
                _buildNavItem(3, Icons.shopping_bag_outlined, l10n.navShop),
                _buildNavItem(4, Icons.person_outline, l10n.navProfile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isActive = _currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        behavior: HitTestBehavior.opaque,
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Top indicator bar
              Container(
                height: 2,
                width: 32,
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.green600 : Colors.transparent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(height: 8),
              // Icon
              Icon(
                icon,
                size: 20,
                color: isActive ? AppTheme.green600 : AppTheme.gray500,
              ),
              const SizedBox(height: 4),
              // Label
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isActive ? AppTheme.green600 : AppTheme.gray500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
