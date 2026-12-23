import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/errors/base_error.dart';
import 'package:portfolio/core/http/models/result.dart';

import '../../models/http_request_model.dart';

@lazySingleton
class HandleJsonResponse<T> {
  Future<MyResult<T>> call(
    MyResult<Response> response,
    ResType responseType,
    ToJsonFunc toJsonFunc,
    ResponseKeyFunc? dataKeyFun,
    ResponseKeyFunc? errorFunc,
  ) async {
    try {
      return await response.when(
        isSuccess: (successData) {
          final responseData = successData?.data;
          switch (responseType) {
            case ResType.type:
              final data = dataKeyFun == null
                  ? responseData
                  : Function.apply(dataKeyFun, [responseData]);
              return MyResult.isSuccess(data as T?);
            case ResType.model:
            case ResType.list:
              final data = Function.apply(toJsonFunc, [
                dataKeyFun == null
                    ? responseData
                    : Function.apply(dataKeyFun, [responseData]),
              ]);
              return MyResult.isSuccess(data as T?);
          }
        },
        isError: MyResult.isError,
      );
    } catch (e) {
      final message = errorFunc == null
          ? e.toString()
          : Function.apply(errorFunc, [response.data]);
      return MyResult.isError(BaseError.unknown(msg: message.toString()));
    }
  }
}

typedef ToJsonFunc = Function(dynamic data);
typedef ResponseKeyFunc = Function(dynamic data);
