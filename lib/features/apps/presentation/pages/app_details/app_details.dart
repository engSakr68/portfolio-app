import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/core/helpers/open_link.dart';
import 'package:portfolio/core/theme/colors/app_colors.dart';
import 'package:portfolio/core/widgets/app_logo.dart';
import 'package:portfolio/core/widgets/brand_icon.dart';
import 'package:portfolio/core/widgets/page_list.dart';
import 'package:portfolio/core/widgets/tag_list.dart';

@RoutePage()
class AppDetailsPage extends StatelessWidget {
  const AppDetailsPage({required this.app, super.key});

  final AppProject app;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final nativeName = app.nativeName;
    final tags = [?app.role, ...app.platforms, ...app.technologies];

    return Scaffold(
      appBar: AppBar(title: Text(app.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 24,
          children: [
            _Column(
              child: Row(
                spacing: 18,
                children: [
                  AppLogo(app, size: 76),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Text(app.name, style: text.headlineSmall),
                        if (nativeName != null)
                          Text(
                            nativeName,
                            locale: const Locale('ar'),
                            style: text.titleMedium?.copyWith(
                              color: context.colors.subtle,
                            ),
                          ),
                        if (app.subtitle.isNotEmpty)
                          Text(app.subtitle, style: text.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (app.screenshotUrls.isNotEmpty) _Screenshots(app),
            _Column(child: Text(app.summary, style: text.bodyLarge)),
            if (tags.isNotEmpty) _Column(child: TagList(tags)),
            if (app.links.isNotEmpty)
              _Column(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final link in app.links)
                      OutlinedButton.icon(
                        onPressed: () => openLink(context, link.url),
                        icon: BrandIcon.store(link.store, size: 18),
                        label: Text(link.store),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Keeps text readable on wide screens while the screenshots run edge to edge.
class _Column extends StatelessWidget {
  const _Column({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Center(
        child: SizedBox(
          width: PageList.maxWidth,
          child: Align(alignment: Alignment.centerLeft, child: child),
        ),
      ),
    );
  }
}

class _Screenshots extends StatelessWidget {
  const _Screenshots(this.app);

  final AppProject app;

  @override
  Widget build(BuildContext context) {
    final height = app.hasTabletScreenshots ? 230.0 : 400.0;
    final width = height * (app.hasTabletScreenshots ? 480 / 360 : 270 / 600);

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: app.screenshotUrls.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) => Semantics(
          image: true,
          label: '${app.name} screen ${index + 1}',
          child: Container(
            width: width,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: context.colors.surfaceMuted,
              borderRadius: BorderRadius.circular(18),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: context.colors.line),
            ),
            child: CachedNetworkImage(
              imageUrl: app.screenshotUrls[index],
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorWidget: (_, _, _) => Icon(
                Icons.image_not_supported_outlined,
                color: context.colors.subtle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
