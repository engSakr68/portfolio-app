import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/routes/router_imports.dart';

@lazySingleton
class GlobalContext {
  BuildContext? context() => getIt.get<AppRouter>().navigatorKey.currentContext;
}
