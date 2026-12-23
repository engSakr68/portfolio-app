import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A brand mark from `assets/icons`, in the colour of the surrounding icons.
class BrandIcon extends StatelessWidget {
  const BrandIcon(this.name, {this.size, this.color, super.key});

  /// The mark of an app store, or a globe for any other website.
  static Widget store(String store, {double? size}) => switch (store) {
    'Google Play' => BrandIcon('google-play', size: size),
    'App Store' => BrandIcon('app-store', size: size),
    _ => Icon(Icons.public, size: size),
  };

  final String name;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final dimension = size ?? theme.size;

    return SvgPicture.asset(
      'assets/icons/$name.svg',
      width: dimension,
      height: dimension,
      excludeFromSemantics: true,
      colorFilter: ColorFilter.mode(
        color ?? theme.color ?? Colors.black,
        BlendMode.srcIn,
      ),
    );
  }
}
