// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/material.dart' as _i5;
import 'package:portfolio/features/apps/presentation/pages/app_details/app_details_imports.dart'
    as _i1;
import 'package:portfolio/features/base/presentation/pages/dashboard/dashboard_imports.dart'
    as _i2;
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart'
    as _i4;

/// generated route for
/// [_i1.AppDetailsPage]
class AppDetailsRoute extends _i3.PageRouteInfo<AppDetailsRouteArgs> {
  AppDetailsRoute({
    required _i4.AppProject app,
    _i5.Key? key,
    List<_i3.PageRouteInfo>? children,
  }) : super(
         AppDetailsRoute.name,
         args: AppDetailsRouteArgs(app: app, key: key),
         initialChildren: children,
       );

  static const String name = 'AppDetailsRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AppDetailsRouteArgs>();
      return _i1.AppDetailsPage(app: args.app, key: args.key);
    },
  );
}

class AppDetailsRouteArgs {
  const AppDetailsRouteArgs({required this.app, this.key});

  final _i4.AppProject app;

  final _i5.Key? key;

  @override
  String toString() {
    return 'AppDetailsRouteArgs{app: $app, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AppDetailsRouteArgs) return false;
    return app == other.app && key == other.key;
  }

  @override
  int get hashCode => app.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i2.DashboardPage]
class DashboardRoute extends _i3.PageRouteInfo<void> {
  const DashboardRoute({List<_i3.PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.DashboardPage();
    },
  );
}
