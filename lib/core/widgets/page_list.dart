import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:portfolio/features/portfolio/domain/requesters/portfolio_requester.dart';

/// A scrolling page: one readable column, with pull to refresh.
class PageList extends StatelessWidget {
  const PageList({required this.children, super.key});

  static const maxWidth = 640.0;
  static const _gutter = 20.0;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => _refresh(context),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final side = ((constraints.maxWidth - maxWidth) / 2).clamp(
              _gutter,
              double.infinity,
            );

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(side, 28, side, 40),
              children: children,
            );
          },
        ),
      ),
    );
  }

  Future<void> _refresh(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final isUpdated = await context.read<PortfolioRequester>().refresh();

    if (!isUpdated) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Couldn’t reach the website. Showing the saved copy.'),
        ),
      );
    }
  }
}

/// The title at the top of a page, with an optional line below it.
class PageTitle extends StatelessWidget {
  const PageTitle(this.title, {this.detail, super.key});

  final String title;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: text.headlineMedium),
          ),
          if (detail != null) Text(detail!, style: text.bodyLarge),
        ],
      ),
    );
  }
}

/// The title above a group of content within a page.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, bottom: 16),
      child: Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
    );
  }
}
