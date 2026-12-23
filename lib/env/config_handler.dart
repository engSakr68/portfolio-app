import 'dart:convert';
import 'dart:io';

import 'app_env_type.dart';
import 'dart_environment_config_reader.dart';

/// Reads the environment file before a release build, matching the Resivo base.
Future<void> handleConfig(AppEnvType env) async {
  final reader = DartEnvironmentConfigReader(
    envType: env,
    argsMap:
        json.decode(File('.run/json/${env.value}.json').readAsStringSync())
            as Map<String, dynamic>,
  );

  stdout.writeln('Handle Config>> ${reader.getAppEnvName()}');
  stdout.writeln('Handle Config>> ${reader.getAppNameEN()}');
  stdout.writeln('Handle Config>> ${reader.getBaseUrl()}');
  stdout.writeln('Handle Config>> ${reader.getAppId()}');
}
