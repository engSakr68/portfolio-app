import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/errors/custom_error.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/helpers/loading_helper.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../../models/request_body_model.dart';
import '../source/dio_helper.dart';
import '../utils/handle_errors.dart';
import '../utils/handle_request_body.dart';

@lazySingleton
class Post extends DioHelper {
  @override
  Future<MyResult<Response>> call(RequestBodyModel params) async {
    if (params.showLoader) {
      getIt<LoadingHelper>().showLoadingDialog();
    }

    final formData = getIt<HandleRequestBody>()(params);
    try {
      final response = await dio.post(
        params.url,
        data: formData ?? json.encode(params.body),
      );
      if (params.showLoader) {
        getIt<LoadingHelper>().dismissDialog();
      }
      return getIt<HandleErrors>().statusError(response, params.errorFunc);
    } on DioException catch (e) {
      if (params.showLoader) {
        getIt<LoadingHelper>().dismissDialog();
      }
      if (params.showPopupOnError == true) {
        getIt<HandleErrors>().catchError(
          context: params.errorContext,
          errorFunc: params.errorFunc,
          response: e.response,
        );
      }
      return MyResult.isError(CustomError(msg: e.message.toString()));
    }
  }
}
