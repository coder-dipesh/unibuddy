import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Monochrome SVGs that should be tinted by the current IconTheme.
/// - If you pass [color], it overrides IconTheme's color.
/// - Otherwise it uses IconTheme color (e.g., active/inactive in tab bars).
class AppSvgIcon extends StatelessWidget {
  final String asset;
  final double? size;
  final Color? color;
  final BoxFit fit;

  const AppSvgIcon(
    this.asset, {
    super.key,
    this.size,
    this.color,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final resolvedSize = size ?? theme.size;
    final resolvedColor = color ?? theme.color;

    return SvgPicture.asset(
      asset,
      width: resolvedSize,
      height: resolvedSize,
      fit: fit,
      // For single‑color paths, this tints the whole icon
      colorFilter: resolvedColor != null
          ? ColorFilter.mode(resolvedColor, BlendMode.srcIn)
          : null,
    );
  }
}

/// Multi‑color SVGs that should NOT be tinted.
/// (Ignores IconTheme color; still uses IconTheme size unless you override.)
class AppMultiColorSvg extends StatelessWidget {
  final String asset;
  final double? size;
  final BoxFit fit;

  const AppMultiColorSvg(
    this.asset, {
    super.key,
    this.size,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final resolvedSize = size ?? theme.size;

    return SvgPicture.asset(
      asset,
      width: resolvedSize,
      height: resolvedSize,
      fit: fit,
      // no colorFilter -> keep original colors
    );
  }
}
