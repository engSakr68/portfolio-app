part of 'app_details_imports.dart';

class AppDetailsController {
  AppDetailsController(this.app);

  final AppProject app;

  List<String> get tags => [?app.role, ...app.platforms, ...app.technologies];

  Future<void> openStore(BuildContext context, String url) {
    return openLink(context, url);
  }
}
