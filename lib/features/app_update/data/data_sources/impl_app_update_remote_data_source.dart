import 'package:injectable/injectable.dart';
import 'package:portfolio/core/http/generic_http/api_names.dart';
import 'package:portfolio/core/http/generic_http/generic_http.dart';
import 'package:portfolio/core/http/models/http_request_model.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/app_update/data/data_sources/app_update_remote_data_source.dart';
import 'package:portfolio/features/app_update/data/models/app_release/app_release.dart';

@Injectable(as: AppUpdateRemoteDataSource)
class ImplAppUpdateRemoteDataSource extends AppUpdateRemoteDataSource {
  @override
  Future<MyResult<AppRelease>> getLatestRelease() {
    return GenericHttpImpl<AppRelease>()(
      HttpRequestModel(
        url: ApiNames.latestRelease,
        requestMethod: RequestMethod.get,
        responseType: ResType.model,
        toJsonFunc: (json) => AppRelease.fromJson(json as Map<String, dynamic>),
        showLoader: false,
        showPopupOnError: false,
      ),
    );
  }
}
