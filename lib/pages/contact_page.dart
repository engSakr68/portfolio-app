import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../config.dart';
import '../cubits/theme_cubit.dart';
import '../data/portfolio.dart';
import '../open_link.dart';
import '../theme/app_colors.dart';
import '../widgets/brand_icon.dart';
import '../widgets/page_list.dart';
import '../widgets/surface_card.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({required this.portfolio, super.key});

  static const _whatsApp = Color(0xFF25D366);
  static const _telegram = Color(0xFF2AABEE);
  static const _linkedIn = Color(0xFF0A66C2);

  final Portfolio portfolio;

  @override
  Widget build(BuildContext context) {
    final profile = portfolio.profile;
    final colors = context.colors;

    return PageList(
      children: [
        const PageTitle(
          'Contact',
          detail:
              'Hiring for a senior Flutter, mobile or full-stack role, or planning a product? I’d like to hear about it.',
        ),
        _Group([
          _ContactRow(
            icon: const Icon(Icons.call_outlined),
            color: colors.accent,
            label: 'Call',
            detail: profile.phone,
            link: 'tel:+${profile.phoneDigits}',
          ),
          _ContactRow(
            icon: const BrandIcon('whatsapp'),
            color: _whatsApp,
            iconColor: const Color(0xFF062B14),
            label: 'WhatsApp',
            detail: profile.phone,
            link: 'https://wa.me/${profile.phoneDigits}',
          ),
          _ContactRow(
            icon: const BrandIcon('telegram'),
            color: _telegram,
            label: 'Telegram',
            detail: profile.phone,
            link: 'https://t.me/+${profile.phoneDigits}',
          ),
          _ContactRow(
            icon: const Icon(Icons.mail_outline_rounded),
            color: colors.accent,
            label: 'Email',
            detail: profile.email,
            link: 'mailto:${profile.email}',
          ),
        ]),
        const SizedBox(height: 12),
        _Group([
          _ContactRow(
            icon: const BrandIcon('linkedin'),
            color: _linkedIn,
            label: 'LinkedIn',
            link: profile.linkedInUrl,
          ),
          _ContactRow(
            icon: const BrandIcon('github'),
            color: const Color(0xFF24292F),
            label: 'GitHub',
            link: profile.gitHubUrl,
          ),
          _ContactRow(
            icon: const Icon(Icons.public),
            color: colors.accent,
            label: 'Website',
            link: portfolio.websiteUrl,
          ),
        ]),
        const SectionTitle('About this app'),
        const _ThemePicker(),
        const SizedBox(height: 12),
        _Group([
          _ContactRow(
            icon: const BrandIcon('flutter'),
            color: _telegram,
            label: 'Built with Flutter',
            detail: 'Read the source code',
            link: sourceCodeUrl,
          ),
        ]),
      ],
    );
  }
}

class _Group extends StatelessWidget {
  const _Group(this.rows);

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (final (index, row) in rows.indexed) ...[
            if (index > 0) Divider(height: 1, color: context.colors.line),
            row,
          ],
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.link,
    this.iconColor = Colors.white,
    this.detail,
  });

  final Widget icon;
  final Color color;
  final Color iconColor;
  final String label;
  final String? detail;
  final String link;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListTile(
      onTap: () => openLink(context, link),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      leading: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(13),
        ),
        child: IconTheme(
          data: IconThemeData(color: iconColor, size: 21),
          child: icon,
        ),
      ),
      title: Text(label, style: text.titleMedium),
      subtitle: detail == null ? null : Text(detail!, style: text.bodyMedium),
      trailing: Icon(
        Icons.arrow_outward_rounded,
        size: 18,
        color: context.colors.subtle,
      ),
    );
  }
}

class _ThemePicker extends StatelessWidget {
  const _ThemePicker();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        backgroundColor: colors.surface,
        foregroundColor: colors.muted,
        selectedBackgroundColor: colors.accentSoft,
        selectedForegroundColor: colors.accentText,
        side: BorderSide(color: colors.line),
        minimumSize: const Size(0, 48),
      ),
      segments: const [
        ButtonSegment(value: ThemeMode.system, label: Text('Automatic')),
        ButtonSegment(value: ThemeMode.light, label: Text('Light')),
        ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
      ],
      selected: {context.watch<ThemeCubit>().state},
      onSelectionChanged: (selection) =>
          context.read<ThemeCubit>().use(selection.first),
    );
  }
}
