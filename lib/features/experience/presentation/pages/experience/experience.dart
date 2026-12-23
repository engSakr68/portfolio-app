import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/core/theme/colors/app_colors.dart';
import 'package:portfolio/core/widgets/page_list.dart';
import 'package:portfolio/core/widgets/surface_card.dart';
import 'package:portfolio/core/widgets/tag_list.dart';

class ExperiencePage extends StatelessWidget {
  const ExperiencePage({
    required this.experience,
    required this.education,
    super.key,
  });

  final List<Job> experience;
  final Education education;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return PageList(
      children: [
        const PageTitle('Experience'),
        for (final job in experience) ...[
          _JobCard(job),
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

class _JobCard extends StatelessWidget {
  const _JobCard(this.job);

  final Job job;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final description = job.description ?? '';
    final company = [
      job.company,
      if (job.context?.isNotEmpty ?? false) job.context,
    ].join(' · ');

    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 14,
            children: [
              _CompanyLogo(job),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 3,
                  children: [
                    Text(job.period, style: text.labelMedium),
                    Text(job.role, style: text.titleMedium),
                    Text(company, style: text.bodyMedium),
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

class _CompanyLogo extends StatelessWidget {
  const _CompanyLogo(this.job);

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
