# Mohamed Saber: portfolio app

A Flutter version of [my portfolio](https://portfolio-six-alpha-9vl8cd40tg.vercel.app): the apps I've worked on, my experience, my CV and ways to reach me.

**[Download for Android](https://github.com/engSakr68/portfolio-app/releases/latest/download/mohamed-saber-portfolio.apk)**. Android asks for permission first, because the app comes from outside the Play Store.

## How it works

- The website publishes its content as [`portfolio.json`](https://portfolio-six-alpha-9vl8cd40tg.vercel.app/portfolio.json), and the app reads it on every start. Publishing the site updates the app.
- The last download is kept on the phone, and a copy ships with the app, so the text is there offline. Images appear once they have been downloaded.
- State is handled with Cubit (`flutter_bloc`). The theme follows the phone until you pick light or dark.

```
lib/
  data/      the feed's models, and the repository that loads and saves it
  cubits/    the portfolio on screen, and the chosen theme
  pages/     About, Apps, app details, Experience, Contact
  theme/     the website's colours and type, in light and dark
  widgets/   shared pieces
```

## Run it

```bash
flutter pub get
flutter run
flutter test
```

To use a local copy of the website from the Android emulator, add `--dart-define=SITE_URL=http://10.0.2.2:8000`.

## Build a release

Put the signing details in `android/key.properties`, which Git ignores. Without that file, the release is signed with the debug key.

```properties
storeFile=../release.jks
storePassword=...
keyAlias=...
keyPassword=...
```

```bash
flutter build apk --release
```

The fonts are used under the [SIL Open Font License](assets/fonts/OFL.txt).
