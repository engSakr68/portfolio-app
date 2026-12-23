part of 'about_widgets_imports.dart';

class AboutPortrait extends StatelessWidget {
  const AboutPortrait({required this.photoUrl, required this.name, super.key});

  final String? photoUrl;
  final String name;

  @override
  Widget build(BuildContext context) {
    final url = photoUrl;
    final initials = Center(
      child: Text(
        [for (final word in name.split(' ')) word.characters.first].join(),
        textScaler: TextScaler.noScaling,
        semanticsLabel: '',
        style: Theme.of(
          context,
        ).textTheme.headlineMedium?.copyWith(color: context.colors.accentText),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: 128,
        height: 128,
        color: context.colors.accentSoft,
        child: url == null
            ? initials
            : Semantics(
                image: true,
                label: 'Photo of $name',
                child: CachedNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorWidget: (_, _, _) => initials,
                ),
              ),
      ),
    );
  }
}
