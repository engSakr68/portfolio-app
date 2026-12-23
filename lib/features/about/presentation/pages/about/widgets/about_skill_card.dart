part of 'about_widgets_imports.dart';

class AboutSkillCard extends StatelessWidget {
  const AboutSkillCard(this.skill, {super.key});

  static const _icons = {
    'layers': Icons.layers_outlined,
    'card': Icons.credit_card_outlined,
    'device': Icons.smartphone_outlined,
    'plug': Icons.power_outlined,
    'rocket': Icons.rocket_launch_outlined,
    'grid': Icons.grid_view_outlined,
  };

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SurfaceCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.colors.accentSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _icons[skill.icon] ?? Icons.check_rounded,
              size: 22,
              color: context.colors.accentText,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text(skill.title, style: text.titleMedium),
                Text(skill.summary, style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
