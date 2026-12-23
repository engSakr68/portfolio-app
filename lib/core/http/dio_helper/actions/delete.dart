import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/errors/custom_error.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/helpers/loading_helper.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../../models/request_body_model.dart';
import '../source/dio_helper.dart';
import '../utils/handle_errors.dart';

@lazySingleton
class Delete extends DioHelper {
  @override
  Future<MyResult<Response>> call(RequestBodyModel params) async {
    if (params.showLoader) {
      getIt<LoadingHelper>().showLoadingDialog();
    }

    try {
      final response = await dio.delete(params.url, data: params.body);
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
          errorFunc: params.errorFunc,
          response: e.response,
        );
      }
      return MyResult.isError(CustomError(msg: e.message.toString()));
    }
  }
}
