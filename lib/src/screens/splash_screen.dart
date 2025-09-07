import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:unibuddy/src/theme/app_tokens.dart';
import '../../src/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _fadeCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  @override
  void initState() {
    super.initState();
    // Navigate after a short pause
    Timer(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRouter.onboarding);
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return CupertinoPageScaffold(
      backgroundColor: AppColors.bg,
      child: SafeArea(
        top: false,
        bottom: true,
        child: Center(
          child: FadeTransition(
            opacity: _fadeCtrl,
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Uni',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(
                    text: 'Buddy',
                    style: TextStyle(color: theme.primaryColor),
                  ),
                ],
              ),
              style: const TextStyle(fontSize: 28, letterSpacing: 0.1),
            ),
          ),
        ),
      ),
    );
  }
}
