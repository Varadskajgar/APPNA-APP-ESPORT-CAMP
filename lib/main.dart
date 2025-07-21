import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/games_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/tournaments_screen.dart';
import 'screens/feed_screen.dart';
import 'screens/clubs_screen.dart';
import 'screens/bracket_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/admin_users_screen.dart';
import 'screens/admin_games_screen.dart';
import 'screens/admin_tournaments_screen.dart';
import 'screens/admin_transactions_screen.dart';
import 'screens/admin_withdraws_screen.dart';
import 'screens/admin_collections_screen.dart';
import 'screens/admin_content_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/admin_dashboard_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/tournament_join_screen.dart';
import 'screens/tournament_info_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'screens/admin_management_screen.dart';
import 'screens/admin_responsive_dashboard.dart';
import 'screens/upcoming_events_screen.dart';
import 'screens/brackets_screen.dart';

class UserRoleProvider extends ChangeNotifier {
  bool _isAdmin = false;
  bool get isAdmin => _isAdmin;
  ThemeMode _themeMode = ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;

  UserRoleProvider() {
    _checkAdmin();
  }

  Future<void> _checkAdmin() async {
    final user = FirebaseAuth.instance.currentUser;
    try {
      if (user != null && user.email != null) {
        final doc = await FirebaseFirestore.instance
            .collection('admins')
            .doc(user.email)
            .get();
        _isAdmin = doc.exists;
      } else {
        _isAdmin = false;
      }
    } catch (e, stack) {
      print('Admin check error: $e');
      print(stack);
      _isAdmin = false;
    }
    notifyListeners();
  }

  void setAdmin(bool value) {
    _isAdmin = value;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  Future<void> checkAdmin() async => await _checkAdmin();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserRoleProvider(),
      child: const EsportCampApp(),
    ),
  );
}

class EsportCampApp extends StatelessWidget {
  const EsportCampApp({super.key});

  @override
  Widget build(BuildContext context) {
    final userRoleProvider = Provider.of<UserRoleProvider>(context);
    return MaterialApp(
      title: 'Match Money Mania',
      theme: appLightTheme,
      darkTheme: appDarkTheme,
      themeMode: userRoleProvider.themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/games': (context) => const GamesScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/tournaments': (context) => const TournamentsScreen(),
        '/feed': (context) => const FeedScreen(),
        '/clubs': (context) => const ClubsScreen(),
        '/bracket': (context) => const BracketScreen(),
        '/brackets': (context) => const BracketsScreen(),
        '/tournament-join': (context) => const TournamentJoinScreen(),
        '/tournament-info': (context) => const TournamentInfoScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/admin-panel': (context) => const AdminResponsiveDashboard(),
        '/admin-users': (context) => const AdminUsersScreen(),
        '/admin-games': (context) => const AdminGamesScreen(),
        '/admin-tournaments': (context) => AdminTournamentsScreen(),
        '/admin-transactions': (context) => const AdminTransactionsScreen(),
        '/admin-withdraws': (context) => const AdminWithdrawsScreen(),
        '/admin-collections': (context) => const AdminCollectionsScreen(),
        '/admin-content': (context) => const AdminContentScreen(),
        '/admin-management': (context) => const AdminManagementScreen(),
        '/leaderboard': (context) => const LeaderboardScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/admin-dashboard': (context) => const AdminDashboardScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/events': (context) => const UpcomingEventsScreen(),
      },
    );
  }
} 