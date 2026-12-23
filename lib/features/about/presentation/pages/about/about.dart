part of 'about_imports.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    required this.portfolio,
    required this.onOpenApps,
    super.key,
  });

  final Portfolio portfolio;
  final VoidCallback onOpenApps;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final AboutController controller = AboutController(
    portfolio: widget.portfolio,
    onOpenApps: widget.onOpenApps,
  );

  @override
  void didUpdateWidget(covariant HomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    controller.update(
      portfolio: widget.portfolio,
      onOpenApps: widget.onOpenApps,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = controller.portfolio.profile;
    final cvUrl = controller.portfolio.cvUrl;
    final text = Theme.of(context).textTheme;

    return PageList(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: AboutPortrait(photoUrl: profile.photoUrl, name: profile.name),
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
        AboutHeadline(profile.title),
        const SizedBox(height: 18),
        Text(profile.summary, style: text.bodyLarge),
        const SizedBox(height: 18),
        AboutFact(
          icon: const Icon(Icons.circle, size: 10, color: AppColors.available),
          label: profile.availability,
        ),
        const SizedBox(height: 8),
        AboutFact(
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
              onPressed: controller.onOpenApps,
              child: const Text('See my apps'),
            ),
            if (cvUrl != null)
              OutlinedButton.icon(
                onPressed: () => controller.openCv(context),
                icon: const Icon(Icons.download_rounded, size: 20),
                label: const Text('Download CV'),
              ),
          ],
        ),
        const SizedBox(height: 36),
        AboutStats(controller.portfolio.stats),
        const SectionTitle('What I bring'),
        for (final skill in controller.portfolio.expertise) ...[
          AboutSkillCard(skill),
          const SizedBox(height: 12),
        ],
        const SectionTitle('Full-stack work'),
        SurfaceCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, item)
                  in controller.portfolio.stack.indexed) ...[
                if (index > 0) Divider(height: 1, color: context.colors.line),
                AboutStackRow(item),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
