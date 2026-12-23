import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../dio_helper/actions/delete.dart';
import '../dio_helper/actions/get.dart';
import '../dio_helper/actions/patch.dart';
import '../dio_helper/actions/post.dart';
import '../dio_helper/actions/put.dart';
import '../dio_helper/utils/handle_json_response.dart';
import '../models/http_request_model.dart';
import '../models/request_body_model.dart';

abstract class GenericHttp<T> {
  Future<MyResult<T>> call(HttpRequestModel model);
}

@lazySingleton
class GenericHttpImpl<T> extends GenericHttp<T> {
  @override
  Future<MyResult<T>> call(HttpRequestModel model) async {
    final params = RequestBodyModel(
      url: model.url,
      isFormData: model.isFormData,
      showLoader: model.showLoader ?? false,
      forceRefresh: model.refresh,
      errorFunc: model.errorFunc ?? (data) => data,
      body: model.requestBody ?? {},
      showPopupOnError: model.showPopupOnError,
      errorContext: model.errorContext,
    );

    late final MyResult<Response> response;
    switch (model.requestMethod) {
      case RequestMethod.get:
        response = await getIt<Get>()(params);
      case RequestMethod.post:
        response = await getIt<Post>()(params);
      case RequestMethod.delete:
        response = await getIt<Delete>()(params);
      case RequestMethod.put:
        response = await getIt<Put>()(params);
      case RequestMethod.patch:
        response = await getIt<Patch>()(params);
    }

    return HandleJsonResponse<T>()(
      response,
      model.responseType,
      model.toJsonFunc ?? (val) {},
      model.responseKey ?? (val) => val,
      model.errorFunc ?? (val) {},
    );
  }
}
