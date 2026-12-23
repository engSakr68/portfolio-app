part of 'experience_widgets_imports.dart';

class CompanyLogo extends StatelessWidget {
  const CompanyLogo(this.job, {super.key});

  final Job job;

  @override
  Widget build(BuildContext context) {
    final logoUrl = job.logoUrl;
    final initials = Center(
      child: Text(
        job.initials,
        textScaler: TextScaler.noScaling,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: context.colors.accentText),
      ),
    );

    return ExcludeSemantics(
      child: Container(
        width: 48,
        height: 48,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: context.colors.accentSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: logoUrl == null
            ? initials
            : CachedNetworkImage(
                imageUrl: logoUrl,
                fit: BoxFit.cover,
                placeholder: (_, _) => initials,
                errorWidget: (_, _, _) => initials,
              ),
      ),
    );
  }
}
