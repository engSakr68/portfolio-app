part of 'app_details_widgets_imports.dart';

/// Keeps text readable on wide screens while the screenshots run edge to edge.
class AppDetailsColumn extends StatelessWidget {
  const AppDetailsColumn({required this.child, super.key});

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
