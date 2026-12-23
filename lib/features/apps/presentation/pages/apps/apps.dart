part of 'apps_imports.dart';

class AppsPage extends StatefulWidget {
  const AppsPage({required this.apps, super.key});

  final List<AppProject> apps;

  @override
  State<AppsPage> createState() => _AppsPageState();
}

class _AppsPageState extends State<AppsPage> {
  late final AppsController controller = AppsController(widget.apps);

  @override
  void didUpdateWidget(covariant AppsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    controller.update(widget.apps);
  }

  @override
  Widget build(BuildContext context) {
    return PageList(
      children: [
        const PageTitle('Apps', detail: 'Tap one for screens and store links.'),
        for (final app in controller.apps) ...[
          AppCard(app: app, controller: controller),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
