/// The website that supplies the app's content.
///
/// Point the app at a local copy of the site with
/// `--dart-define=SITE_URL=http://10.0.2.2:8000`.
const siteUrl = String.fromEnvironment(
  'SITE_URL',
  defaultValue: 'https://portfolio-six-alpha-9vl8cd40tg.vercel.app',
);

final Uri feedUrl = Uri.parse('$siteUrl/portfolio.json');

const sourceCodeUrl = 'https://github.com/engSakr68/portfolio-app';
