import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/screens/calendar_screen.dart';
import 'package:unibuddy/src/screens/home_screen.dart';
import 'package:unibuddy/src/screens/manage_project_screen.dart';
import 'package:unibuddy/src/screens/notification_screen.dart';
import 'package:unibuddy/src/screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/verification_screen.dart';
import 'screens/profile_screen.dart';

class AppRouter {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const verification = '/verification';
  static const profile = '/profile';
  static const home = '/home';
  static const app_notification = '/app_notification';
  static const manage_project = '/manage_project';

  static const calendar = '/calendar';
  static const test_dart = '/test_dart';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return CupertinoPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return CupertinoPageRoute(builder: (_) => const OnboardingScreen());
      case home:
        return CupertinoPageRoute(builder: (_) => const HomeScreen());
      case login:
        return CupertinoPageRoute(builder: (_) => const LoginScreen());
      case register:
        return CupertinoPageRoute(builder: (_) => const RegisterScreen());
      case verification:
        return CupertinoPageRoute(builder: (_) => const VerificationScreen());
      case app_notification:
        return CupertinoPageRoute(builder: (_) => const NotificationScreen());
      case calendar:
        return CupertinoPageRoute(builder: (_) => const CalendarScreen());
      case manage_project:
        return CupertinoPageRoute(builder: (_) => const ManageProjectsScreen());
      case profile:
        return CupertinoPageRoute(builder: (_) => const ProfileScreen());
        {}

      default:
        return CupertinoPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
