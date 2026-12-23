part of 'router_imports.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  final List<AutoRoute> routes = [
    AutoRoute(page: DashboardRoute.page, initial: true),
    ...baseRoute,
    ...appsRoute,
  ];
}
