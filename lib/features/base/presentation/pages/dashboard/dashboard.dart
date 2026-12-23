import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/requester/consumer/requester_consumer.dart';
import 'package:portfolio/core/widgets/failure_view_widget.dart';
import 'package:portfolio/features/about/presentation/pages/about/about.dart';
import 'package:portfolio/features/apps/presentation/pages/apps/apps.dart';
import 'package:portfolio/features/contact/presentation/pages/contact/contact.dart';
import 'package:portfolio/features/experience/presentation/pages/experience/experience.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/features/portfolio/domain/requesters/portfolio_requester.dart';

/// The four pages behind the bottom navigation bar.
@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<Portfolio>(
      requester: context.read<PortfolioRequester>(),
      loadingBuilder: (_) => const Scaffold(),
      failureBuilder: (_, error, retry) => Scaffold(
        body: FailureViewWidget(error: error, onRetry: retry),
      ),
      successBuilder: (context, portfolio) =>
          _DashboardBody(portfolio: portfolio),
    );
  }
}

class _DashboardBody extends StatefulWidget {
  const _DashboardBody({required this.portfolio});

  final Portfolio portfolio;

  @override
  State<_DashboardBody> createState() => _DashboardBodyState();
}

class _DashboardBodyState extends State<_DashboardBody> {
  static const _home = 0;
  static const _apps = 1;

  int _page = _home;

  void _open(int page) => setState(() => _page = page);

  @override
  Widget build(BuildContext context) {
    final portfolio = widget.portfolio;

    return PopScope(
      canPop: _page == _home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _open(_home);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _page,
          children: [
            HomePage(portfolio: portfolio, onOpenApps: () => _open(_apps)),
            AppsPage(apps: portfolio.apps),
            ExperiencePage(
              experience: portfolio.experience,
              education: portfolio.education,
            ),
            ContactPage(portfolio: portfolio),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _page,
          onDestinationSelected: _open,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'About',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view_outlined),
              selectedIcon: Icon(Icons.grid_view_rounded),
              label: 'Apps',
            ),
            NavigationDestination(
              icon: Icon(Icons.work_outline_rounded),
              selectedIcon: Icon(Icons.work_rounded),
              label: 'Experience',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded),
              label: 'Contact',
            ),
          ],
        ),
      ),
    );
  }
}
