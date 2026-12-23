part of 'contact_widgets_imports.dart';

class ContactGroup extends StatelessWidget {
  const ContactGroup(this.rows, {super.key});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (index, row) in rows.indexed) ...[
            if (index > 0) Divider(height: 1, color: context.colors.line),
            row,
          ],
        ],
      ),
    );
  }
}
