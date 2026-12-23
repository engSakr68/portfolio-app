part of 'about_widgets_imports.dart';

class AboutStats extends StatelessWidget {
  const AboutStats(this.stats, {super.key});

  final List<Stat> stats;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 14,
      children: [
        for (final stat in stats)
          Expanded(
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  FittedBox(
                    child: Text.rich(
                      TextSpan(
                        text: stat.value,
                        children: [
                          if (stat.unit.isNotEmpty)
                            TextSpan(
                              text: ' ${stat.unit}',
                              style: text.titleMedium?.copyWith(
                                color: context.colors.subtle,
                              ),
                            ),
                        ],
                      ),
                      style: text.headlineMedium,
                    ),
                  ),
                  Text(stat.label, style: text.labelMedium),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
