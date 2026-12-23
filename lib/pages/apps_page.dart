import 'package:flutter/material.dart';

import '../data/portfolio.dart';
import '../theme/app_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/page_list.dart';
import '../widgets/surface_card.dart';
import 'app_details_page.dart';

class AppsPage extends StatelessWidget {
  const AppsPage({required this.apps, super.key});

  final List<AppProject> apps;

  @override
  Widget build(BuildContext context) {
    return PageList(
      children: [
        const PageTitle('Apps', detail: 'Tap one for screens and store links.'),
        for (final app in apps) ...[_AppCard(app), const SizedBox(height: 12)],
      ],
    );
  }
}

class _AppCard extends StatelessWidget {
  const _AppCard(this.app);

  final AppProject app;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: () => Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => AppDetailsPage(app))),
      child: Row(
        spacing: 16,
        children: [
          AppLogo(app),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Text(app.name, style: text.titleLarge),
                if (app.subtitle.isNotEmpty)
                  Text(app.subtitle, style: text.labelMedium),
                Text(
                  app.summary,
                  style: text.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: context.colors.subtle),
        ],
      ),
    );
  }
}
