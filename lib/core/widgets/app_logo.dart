import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';

/// An app's store icon, or its initial on its own colour when it has none.
class AppLogo extends StatelessWidget {
  const AppLogo(this.app, {this.size = 56, super.key});

  final AppProject app;
  final double size;

  @override
  Widget build(BuildContext context) {
    final iconUrl = app.iconUrl;
    final initial = _Initial(app: app, size: size);

    return Hero(
      tag: 'app-logo-${app.slug}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.26),
        child: SizedBox.square(
          dimension: size,
          child: iconUrl == null
              ? initial
              : CachedNetworkImage(
                  imageUrl: iconUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => initial,
                  errorWidget: (_, _, _) => initial,
                ),
        ),
      ),
    );
  }
}

class _Initial extends StatelessWidget {
  const _Initial({required this.app, required this.size});

  final AppProject app;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ColoredBox(
        color: app.color,
        child: Center(
          child: Text(
            app.glyph,
            textScaler: TextScaler.noScaling,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontSize: size * 0.46,
              height: 1,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}
