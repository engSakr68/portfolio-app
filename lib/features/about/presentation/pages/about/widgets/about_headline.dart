part of 'about_widgets_imports.dart';

/// The job title, with the part before the slash in the accent colour.
class AboutHeadline extends StatelessWidget {
  const AboutHeadline(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final slash = title.indexOf(' / ');
    final lead = slash < 0 ? title : title.substring(0, slash);
    final rest = slash < 0 ? '' : title.substring(slash);

    return Text.rich(
      TextSpan(
        text: lead,
        style: TextStyle(color: context.colors.accentText),
        children: [
          TextSpan(
            text: rest,
            style: TextStyle(color: context.colors.ink),
          ),
        ],
      ),
      style: Theme.of(context).textTheme.titleMedium,
    );
  }
}
