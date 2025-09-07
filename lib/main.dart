import 'package:flutter/cupertino.dart';
import 'src/app_router.dart';
import 'src/theme/cupertino_theme_dark.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UniBuddyApp());
}

class UniBuddyApp extends StatelessWidget {
  const UniBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'UniBuddy',
      theme: kCupertinoDarkTheme,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRouter.splash,
    );
  }
}
