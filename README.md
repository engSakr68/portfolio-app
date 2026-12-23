# Mohamed Saber: portfolio app

A Flutter version of [my portfolio](https://portfolio-six-alpha-9vl8cd40tg.vercel.app): the apps I've worked on, my experience, my CV and ways to reach me.

**[Download for Android](https://github.com/engSakr68/portfolio-app/releases/latest/download/mohamed-saber-portfolio.apk)**. Android asks for permission first, because the app comes from outside the Play Store.

## How it works

- The website publishes its content as [`portfolio.json`](https://portfolio-six-alpha-9vl8cd40tg.vercel.app/portfolio.json), and the app reads it on every start. Publishing the site updates the app.
- When a newer release is out, the Android app says so and links to the download.
- The last download is kept on the phone, and a copy ships with the app, so the text is there offline. Images appear once they have been downloaded.
- The app uses the same layout and core as the Resivo base: GetIt and Injectable, Dio, `MyResult`, requesters, auto_route, DeviceCubit, and AdaptiveTheme. The theme follows the phone until you pick light or dark.

```
lib/
  core/        shared HTTP, DI, routing, theme, and widgets
  env/         dev, stage, and prod settings
  features/    About, Apps, Experience, Contact, and the portfolio feed.
               Each page keeps its screen, imports, and controller apart.
  main.dart
  my_app.dart
```

## Run it

```bash
flutter pub get
flutter run --flavor prod --dart-define-from-file=.run/json/prod.json
flutter test
```

Android needs a flavor: `dev`, `stage`, or `prod`. Each one keeps the same application id.

To use a local copy of the website from the Android emulator, add `--dart-define=SITE_URL=http://10.0.2.2:8000`.

After changing Injectable, Freezed, or route annotations:

```bash
dart run build_runner build
```

## Build a release

Put the signing details in `android/key.properties`, which Git ignores. Without that file, the release is signed with the debug key.

```properties
storeFile=../release.jks
storePassword=...
keyAlias=...
keyPassword=...
```

```bash
dart run lib/env/env_specific_handlers/prod_handler.dart
flutter build apk --release --flavor prod --dart-define-from-file=.run/json/prod.json
```

The fonts are used under the [SIL Open Font License](assets/fonts/OFL.txt).
