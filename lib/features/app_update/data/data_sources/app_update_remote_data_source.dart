import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/app_update/data/models/app_release/app_release.dart';

abstract class AppUpdateRemoteDataSource {
  Future<MyResult<AppRelease>> getLatestRelease();
}
