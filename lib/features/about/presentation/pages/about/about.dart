import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/core/helpers/open_link.dart';
import 'package:portfolio/core/theme/colors/app_colors.dart';
import 'package:portfolio/core/widgets/page_list.dart';
import 'package:portfolio/core/widgets/surface_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    required this.portfolio,
    required this.onOpenApps,
    super.key,
  });

  final Portfolio portfolio;
  final VoidCallback onOpenApps;

  @override
  Widget build(BuildContext context) {
    final profile = portfolio.profile;
    final cvUrl = portfolio.cvUrl;
    final text = Theme.of(context).textTheme;

    return PageList(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: _Portrait(photoUrl: profile.photoUrl, name: profile.name),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          label: profile.name,
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              profile.name.replaceFirst(' ', '\n'),
              style: text.displayLarge,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _Headline(profile.title),
        const SizedBox(height: 18),
        Text(profile.summary, style: text.bodyLarge),
        const SizedBox(height: 18),
        _Fact(
          icon: const Icon(Icons.circle, size: 10, color: AppColors.available),
          label: profile.availability,
        ),
        const SizedBox(height: 8),
        _Fact(
          icon: Icon(
            Icons.place_outlined,
            size: 18,
            color: context.colors.subtle,
          ),
          label: profile.location,
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton(
              onPressed: onOpenApps,
              child: const Text('See my apps'),
            ),
            if (cvUrl != null)
              OutlinedButton.icon(
                onPressed: () => openLink(context, cvUrl),
                icon: const Icon(Icons.download_rounded, size: 20),
                label: const Text('Download CV'),
              ),
          ],
        ),
        const SizedBox(height: 36),
        _Stats(portfolio.stats),
        const SectionTitle('What I bring'),
        for (final skill in portfolio.expertise) ...[
          _SkillCard(skill),
          const SizedBox(height: 12),
        ],
        const SectionTitle('Full-stack work'),
        SurfaceCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, item) in portfolio.stack.indexed) ...[
                if (index > 0) Divider(height: 1, color: context.colors.line),
                _StackRow(item),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait({required this.photoUrl, required this.name});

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

/// The job title, with the part before the slash in the accent colour.
class _Headline extends StatelessWidget {
  const _Headline(this.title);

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

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label});

  final Widget icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        SizedBox(width: 18, height: 22, child: Center(child: icon)),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats(this.stats);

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

class _SkillCard extends StatelessWidget {
  const _SkillCard(this.skill);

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

class _StackRow extends StatelessWidget {
  const _StackRow(this.item);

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
