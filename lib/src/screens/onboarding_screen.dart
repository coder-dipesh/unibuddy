// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import '../../src/app_router.dart';
import 'package:flutter/material.dart' show Colors;

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _index = 0;

  final _pages = const [
    _OnbPageData(
      title: 'Enhanced\nTime Management ⏱️',
      body:
          'Say goodbye to last‑minute cramming and hello to a well‑structured study routine.',
      image: 'assets/illustrations/onboarding1.png',
    ),
    _OnbPageData(
      title: 'Improved Focus 🎯',
      body:
          'You’ll find it easier to concentrate on your studies, improving comprehension and retention.',
      image: 'assets/illustrations/onboarding2.png',
    ),
    _OnbPageData(
      title: 'Academic Success 🏆',
      body:
          'By consistently using UniBuddy, you’re equipping yourself with the tools for academic success.',
      image: 'assets/illustrations/onboarding3.png',
    ),
  ];

  void _next() {
    if (_index < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      _finish();
    }
  }

  void _skip() => _finish();

  void _finish() {
    Navigator.pushNamed(context, AppRouter.login);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final p in _pages) {
      if (p.image != null) {
        precacheImage(AssetImage(p.image!), context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return CupertinoPageScaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        bottom: true,
        child: Column(
          children: [
            // Title/status spacer
            const SizedBox(height: 8),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) {
                  final data = _pages[i];
                  return _OnboardingPage(data: data);
                },
              ),
            ),
            const SizedBox(height: 8),
            _Dots(count: _pages.length, index: _index),
            const SizedBox(height: 16),

            // Buttons area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  _PrimaryActionButton(
                    label: _index == _pages.length - 1 ? "Let's Start" : 'Next',
                    onPressed: _next,
                  ),
                  const SizedBox(height: 14),
                  _SecondaryGhostButton(label: 'Skip', onPressed: _skip),
                  const SizedBox(height: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final _OnbPageData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      children: [
        // Illustration container with rounded top corners & gentle blue gradient
        AspectRatio(
          aspectRatio: 1.0,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(0, 0),
                end: Alignment.topCenter,
                colors: [Color(0xFF4285F4), Color(0xFF0F1115)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(400)),
            ),
            child: ClipRRect(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (data.image != null)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Image.asset(
                          data.image!,
                          fit: BoxFit.contain, // keep proportions
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    )
                  else
                    Center(
                      child: Icon(
                        CupertinoIcons.book_solid,
                        size: 120,
                        color: theme.primaryColor.withOpacity(.8),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        Text(
          data.title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Text(
          data.body,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, color: Color(0xFFB6BEC9)),
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  final int count;
  final int index;
  const _Dots({required this.count, required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 6,
          width: active ? 18 : 6,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: active ? theme.primaryColor : const Color(0xFF4C5561),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}

class _OnbPageData {
  final String title;
  final String body;
  final String? image; // optional asset path
  const _OnbPageData({required this.title, required this.body, this.image});
}

// Primary blue, chunky squircle
class _PrimaryActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PrimaryActionButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return Center(
      child: CupertinoButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        child: Container(
          constraints: const BoxConstraints(minWidth: 148, minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: ShapeDecoration(
            color: theme.primaryColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(18)),
            ),
            shadows: const [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: CupertinoColors.white,
            ),
          ),
        ),
      ),
    );
  }
}

// Secondary ghost style (dark chip with blue text)
class _SecondaryGhostButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _SecondaryGhostButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return Center(
      child: CupertinoButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        child: Container(
          constraints: const BoxConstraints(minWidth: 148, minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: ShapeDecoration(
            color: const Color(0xFF14171C).withOpacity(.75), // translucent dark
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(18)),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: theme.primaryColor, // blue text
            ),
          ),
        ),
      ),
    );
  }
}
