part of 'apps_imports.dart';

class AppsController {
  AppsController(this.apps);

  List<AppProject> apps;

  void update(List<AppProject> apps) {
    this.apps = apps;
  }

  Future<void> openApp(BuildContext context, AppProject app) {
    return context.router.push(AppDetailsRoute(app: app));
  }
}
