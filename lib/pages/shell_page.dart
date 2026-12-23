import 'package:flutter/material.dart';

import '../data/portfolio.dart';
import 'apps_page.dart';
import 'contact_page.dart';
import 'experience_page.dart';
import 'home_page.dart';

/// The four pages behind the bottom navigation bar.
class ShellPage extends StatefulWidget {
  const ShellPage({required this.portfolio, super.key});

  final Portfolio portfolio;

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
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
