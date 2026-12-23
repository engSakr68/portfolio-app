enum AppEnvType {
  dev('.run/dev.run.xml', 'dev'),
  stage('.run/stage.run.xml', 'stage'),
  prod('.run/prod.run.xml', 'prod');

  const AppEnvType(this.path, this.value);

  final String path;
  final String value;

  factory AppEnvType.fromValue(String value) {
    try {
      return AppEnvType.values.firstWhere((element) => element.value == value);
    } catch (_) {}
    return dev;
  }
}
