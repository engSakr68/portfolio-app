part of 'apps_widgets_imports.dart';

class AppCard extends StatelessWidget {
  const AppCard({required this.app, required this.controller, super.key});

  final AppProject app;
  final AppsController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: () => controller.openApp(context, app),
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
