import 'package:flutter/material.dart';

import 'package:portfolio/core/theme/colors/app_colors.dart';

/// Short facts, such as platforms and technologies, shown as wrapping chips.
class TagList extends StatelessWidget {
  const TagList(this.tags, {super.key});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final tag in tags)
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.surfaceMuted,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.colors.line),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(tag, style: Theme.of(context).textTheme.labelMedium),
            ),
          ),
      ],
    );
  }
}
