// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppCarousel extends StatefulWidget {
  final List<Widget> pages;
  final double height;

  const AppCarousel({super.key, required this.pages, this.height = 160});

  @override
  State<AppCarousel> createState() => _AppCarouselState();
}

class _AppCarouselState extends State<AppCarousel> {
  final controller = PageController();
  int index = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: PageView(
              controller: controller,
              onPageChanged: (i) => setState(() => index = i),
              children: widget.pages,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          children: List.generate(widget.pages.length, (i) {
            final active = i == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              height: 6,
              width: active ? 18 : 6,
              decoration: BoxDecoration(
                color: active
                    ? scheme.primary
                    : scheme.onSurfaceVariant.withOpacity(.5),
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
      ],
    );
  }
}
