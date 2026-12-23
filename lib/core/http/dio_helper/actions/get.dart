import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/errors/custom_error.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../../models/request_body_model.dart';
import '../source/dio_helper.dart';
import '../utils/dio_options.dart';
import '../utils/handle_errors.dart';

@lazySingleton
class Get extends DioHelper {
  @override
  Future<MyResult<Response>> call(RequestBodyModel params) async {
    try {
      final response = await dio.get(
        params.url,
        options: getIt<DioOptions>()(forceRefresh: params.forceRefresh),
      );
      return getIt<HandleErrors>().statusError(response, params.errorFunc);
    } on DioException catch (e) {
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
