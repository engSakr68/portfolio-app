part of 'dashboard_imports.dart';

class DashboardController {
  static const home = 0;
  static const apps = 1;

  int page = home;

  bool get canPop => page == home;

  void open(int page) {
    this.page = page;
  }
}
