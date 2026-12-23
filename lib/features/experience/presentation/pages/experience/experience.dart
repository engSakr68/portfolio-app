part of 'experience_imports.dart';

class ExperiencePage extends StatefulWidget {
  const ExperiencePage({
    required this.experience,
    required this.education,
    super.key,
  });

  final List<Job> experience;
  final Education education;

  @override
  State<ExperiencePage> createState() => _ExperiencePageState();
}

class _ExperiencePageState extends State<ExperiencePage> {
  late final ExperienceController controller = ExperienceController(
    experience: widget.experience,
    education: widget.education,
  );

  @override
  void didUpdateWidget(covariant ExperiencePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    controller.update(
      experience: widget.experience,
      education: widget.education,
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final education = controller.education;

    return PageList(
      children: [
        const PageTitle('Experience'),
        for (final job in controller.experience) ...[
          JobCard(job: job, controller: controller),
          const SizedBox(height: 12),
        ],
        const SectionTitle('Education'),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(education.period, style: text.labelMedium),
              Text(education.degree, style: text.titleMedium),
              Text(education.school, style: text.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
