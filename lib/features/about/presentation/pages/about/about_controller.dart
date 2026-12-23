part of 'about_imports.dart';

class AboutController {
  AboutController({required this.portfolio, required this.onOpenApps});

  Portfolio portfolio;
  VoidCallback onOpenApps;

  void update({
    required Portfolio portfolio,
    required VoidCallback onOpenApps,
  }) {
    this.portfolio = portfolio;
    this.onOpenApps = onOpenApps;
  }

  Future<void> openCv(BuildContext context) async {
    final cvUrl = portfolio.cvUrl;
    if (cvUrl == null) {
      return;
    }

    await openLink(context, cvUrl);
  }
}
