import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/app_update/domain/models/app_update.dart';

abstract class AppUpdateRepository {
  /// The update to offer, or null when there is nothing new to say.
  Future<MyResult<AppUpdate?>> getUpdate();

  /// Stop offering [update]. A later version is offered again.
  Future<void> dismiss(AppUpdate update);
}
