import 'package:portfolio/env/app_env_type.dart';
import 'package:portfolio/env/config_handler.dart';

Future<void> main() async {
  await handleConfig(AppEnvType.stage);
}
