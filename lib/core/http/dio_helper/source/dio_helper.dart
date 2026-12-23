import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/http/generic_http/api_names.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../../models/request_body_model.dart';
import '../utils/dio_header.dart';

abstract class DioHelper {
  Dio get dio {
    if (getIt.isRegistered<Dio>()) {
      return getIt<Dio>();
    }

    return Dio(
        BaseOptions(
          baseUrl: ApiNames.baseUrl,
          headers: getIt<DioHeader>().call(),
          connectTimeout: const Duration(seconds: 12),
          receiveTimeout: const Duration(seconds: 12),
        ),
      )
      ..interceptors.add(
        LogInterceptor(
          responseBody: false,
          requestBody: false,
          logPrint: (data) => log(data.toString()),
        ),
      );
  }

  Future<MyResult<Response>> call(RequestBodyModel params);
}
