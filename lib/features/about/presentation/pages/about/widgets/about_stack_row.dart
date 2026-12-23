part of 'about_widgets_imports.dart';

class AboutStackRow extends StatelessWidget {
  const AboutStackRow(this.item, {super.key});

  final StackItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(item.name, style: text.titleMedium),
                Text(item.detail, style: text.bodyMedium),
              ],
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: item.isCore ? colors.accentSoft : colors.surfaceMuted,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(
                item.level,
                style: text.labelMedium?.copyWith(
                  color: item.isCore ? colors.accentText : colors.subtle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
