/// A version newer than the one on this phone.
class AppUpdate {
  const AppUpdate({required this.version, required this.installedVersion});

  final String version;
  final String installedVersion;
}
