part of 'experience_widgets_imports.dart';

class JobCard extends StatelessWidget {
  const JobCard({required this.job, required this.controller, super.key});

  final Job job;
  final ExperienceController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final description = job.description ?? '';

    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              CompanyLogo(job),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 3,
                  children: [
                    Text(job.period, style: text.labelMedium),
                    Text(job.role, style: text.titleMedium),
                    Text(controller.companyLabel(job), style: text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
          if (description.isNotEmpty) Text(description, style: text.bodyMedium),
          for (final highlight in job.highlights)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Icon(
                    Icons.circle,
                    size: 6,
                    color: context.colors.accentText,
                  ),
                ),
                Expanded(child: Text(highlight, style: text.bodyMedium)),
              ],
            ),
          if (job.tags.isNotEmpty) TagList(job.tags),
        ],
      ),
    );
  }
}
