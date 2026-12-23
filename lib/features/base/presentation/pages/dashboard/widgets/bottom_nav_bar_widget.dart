part of 'dashboard_widgets_imports.dart';

class BottomNavBarWidget extends StatelessWidget {
  const BottomNavBarWidget({
    required this.page,
    required this.onOpen,
    super.key,
  });

  final int page;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: page,
      onDestinationSelected: onOpen,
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
    );
  }
}
