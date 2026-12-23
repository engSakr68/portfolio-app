part of 'app_details_imports.dart';

@RoutePage()
class AppDetailsPage extends StatefulWidget {
  const AppDetailsPage({required this.app, super.key});

  final AppProject app;

  @override
  State<AppDetailsPage> createState() => _AppDetailsPageState();
}

class _AppDetailsPageState extends State<AppDetailsPage> {
  late final AppDetailsController controller = AppDetailsController(widget.app);

  @override
  Widget build(BuildContext context) {
    final app = controller.app;
    final text = Theme.of(context).textTheme;
    final nativeName = app.nativeName;
    final tags = controller.tags;

    return Scaffold(
      appBar: AppBar(title: Text(app.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 24,
          children: [
            AppDetailsColumn(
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
            if (app.screenshotUrls.isNotEmpty) AppDetailsScreenshots(app),
            AppDetailsColumn(child: Text(app.summary, style: text.bodyLarge)),
            if (tags.isNotEmpty) AppDetailsColumn(child: TagList(tags)),
            if (app.links.isNotEmpty)
              AppDetailsColumn(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final link in app.links)
                      OutlinedButton.icon(
                        onPressed: () =>
                            controller.openStore(context, link.url),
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
