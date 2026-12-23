import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/requester/requester.dart';
import 'package:portfolio/core/requester/state/requester_state.dart';
import 'package:portfolio/features/app_update/domain/models/app_update.dart';
import 'package:portfolio/features/app_update/domain/repositories/app_update_repository.dart';

/// Holds the update on offer. Without one, or when the check fails, it stays
/// empty and the app says nothing.
class AppUpdateRequester extends Requester<AppUpdate> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    final result = await getIt<AppUpdateRepository>().getUpdate();
    final update = result.data;

    if (result.isSuccess && update != null && !isClosed) {
      successState(update);
    }
  }

  Future<void> dismiss() async {
    final update = data;
    if (update == null) {
      return;
    }

    emit(const RequesterState.init());
    await getIt<AppUpdateRepository>().dismiss(update);
  }
}
