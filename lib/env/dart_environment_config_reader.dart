import 'app_env_type.dart';
import 'i_environment_config_reader.dart';

class DartEnvironmentConfigReader implements IEnvironmentConfigReader {
  DartEnvironmentConfigReader({required this.envType, required this.argsMap});

  final AppEnvType envType;
  final Map<String, dynamic> argsMap;

  @override
  String getBaseUrl() {
    final base = argsMap['SITE_URL'] ?? argsMap['APP_BASE_URL'];
    final value = base.toString();
    return value.startsWith('http') ? value : 'https://$value';
  }

  @override
  String getAppNameEN() => argsMap['APP_APP_NAME_EN'] as String;

  @override
  String getAppEnvName() => argsMap['APP_ENV_NAME'] as String;

  @override
  String getAppId() => argsMap['APP_ID'] as String;
}
