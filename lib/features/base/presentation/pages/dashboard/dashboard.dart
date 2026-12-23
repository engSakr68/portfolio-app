part of 'dashboard_imports.dart';

/// The four pages behind the bottom navigation bar.
@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final DashboardController controller = DashboardController();

  void _open(int page) {
    controller.open(page);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<Portfolio>(
      requester: context.read<PortfolioRequester>(),
      loadingBuilder: (_) => const Scaffold(),
      failureBuilder: (_, error, retry) => Scaffold(
        body: FailureViewWidget(error: error, onRetry: retry),
      ),
      successBuilder: (context, portfolio) {
        return PopScope(
          canPop: controller.canPop,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _open(DashboardController.home);
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: controller.page,
              children: [
                HomePage(
                  portfolio: portfolio,
                  onOpenApps: () => _open(DashboardController.apps),
                ),
                AppsPage(apps: portfolio.apps),
                ExperiencePage(
                  experience: portfolio.experience,
                  education: portfolio.education,
                ),
                ContactPage(portfolio: portfolio),
              ],
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const UpdateNotice(),
                BottomNavBarWidget(page: controller.page, onOpen: _open),
              ],
            ),
          ),
        );
      },
    );
  }
}
