import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/helpers/shared_pref_service.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/app_update/data/data_sources/app_update_remote_data_source.dart';
import 'package:portfolio/features/app_update/domain/models/app_update.dart';
import 'package:portfolio/features/app_update/domain/repositories/app_update_repository.dart';

@Injectable(as: AppUpdateRepository)
class ImplAppUpdateRepository extends AppUpdateRepository {
  ImplAppUpdateRepository(this._remote, this._preferences);

  final AppUpdateRemoteDataSource _remote;
  final SharedPrefService _preferences;

  @override
  Future<MyResult<AppUpdate?>> getUpdate() async {
    // Only Android can install the file that a release carries.
    if (defaultTargetPlatform != TargetPlatform.android) {
      return const MyResult.isSuccess(null);
    }

    final latest = await _remote.getLatestRelease();
    if (latest.isError) {
      return MyResult.isError(latest.error!);
    }

    final release = latest.data;
    final installed = (await PackageInfo.fromPlatform()).version;
    final dismissed = await _preferences.getString(
      ApplicationConstants.keyDismissedUpdate,
    );

    if (release == null ||
        !release.hasAndroidDownload ||
        release.version == dismissed ||
        !_isNewer(release.version, installed)) {
      return const MyResult.isSuccess(null);
    }

    return MyResult.isSuccess(
      AppUpdate(version: release.version, installedVersion: installed),
    );
  }

  @override
  Future<void> dismiss(AppUpdate update) {
    return _preferences.saveString(
      ApplicationConstants.keyDismissedUpdate,
      update.version,
    );
  }

  /// Compares by number, so 1.10.0 is newer than 1.9.0.
  bool _isNewer(String version, String installed) {
    final candidate = _numbers(version);
    final current = _numbers(installed);
    if (candidate == null || current == null) {
      return false;
    }

    for (var i = 0; i < candidate.length; i++) {
      if (candidate[i] != current[i]) {
        return candidate[i] > current[i];
      }
    }
    return false;
  }

  List<int>? _numbers(String version) {
    final match = RegExp(r'^(\d+)\.(\d+)\.(\d+)$').firstMatch(version);

    return match?.groups([1, 2, 3]).map((part) => int.parse(part!)).toList();
  }
}
