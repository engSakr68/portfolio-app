part of 'contact_imports.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({required this.portfolio, super.key});

  final Portfolio portfolio;

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late final ContactController controller = ContactController(widget.portfolio);

  @override
  void didUpdateWidget(covariant ContactPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    controller.update(widget.portfolio);
  }

  @override
  Widget build(BuildContext context) {
    final profile = controller.portfolio.profile;
    final colors = context.colors;

    return PageList(
      children: [
        const PageTitle(
          'Contact',
          detail:
              'Hiring for a senior Flutter, mobile or full-stack role, or planning a product? I’d like to hear about it.',
        ),
        ContactGroup([
          ContactRow(
            icon: const Icon(Icons.call_outlined),
            color: colors.accent,
            label: 'Call',
            detail: profile.phone,
            link: 'tel:+${profile.phoneDigits}',
            controller: controller,
          ),
          ContactRow(
            icon: const BrandIcon('whatsapp'),
            color: ContactController.whatsApp,
            iconColor: const Color(0xFF062B14),
            label: 'WhatsApp',
            detail: profile.phone,
            link: 'https://wa.me/${profile.phoneDigits}',
            controller: controller,
          ),
          ContactRow(
            icon: const BrandIcon('telegram'),
            color: ContactController.telegram,
            label: 'Telegram',
            detail: profile.phone,
            link: 'https://t.me/+${profile.phoneDigits}',
            controller: controller,
          ),
          ContactRow(
            icon: const Icon(Icons.mail_outline_rounded),
            color: colors.accent,
            label: 'Email',
            detail: profile.email,
            link: 'mailto:${profile.email}',
            controller: controller,
          ),
        ]),
        const SizedBox(height: 12),
        ContactGroup([
          ContactRow(
            icon: const BrandIcon('linkedin'),
            color: ContactController.linkedIn,
            label: 'LinkedIn',
            link: profile.linkedInUrl,
            controller: controller,
          ),
          ContactRow(
            icon: const BrandIcon('github'),
            color: const Color(0xFF24292F),
            label: 'GitHub',
            link: profile.gitHubUrl,
            controller: controller,
          ),
          ContactRow(
            icon: const Icon(Icons.public),
            color: colors.accent,
            label: 'Website',
            link: controller.portfolio.websiteUrl,
            controller: controller,
          ),
        ]),
        const SectionTitle('About this app'),
        ThemePicker(controller: controller),
        const SizedBox(height: 12),
        ContactGroup([
          ContactRow(
            icon: const BrandIcon('flutter'),
            color: ContactController.telegram,
            label: 'Built with Flutter',
            detail: 'Read the source code',
            link: AppConfig.sourceCodeUrl,
            controller: controller,
          ),
        ]),
      ],
    );
  }
}
