import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DioOptions {
  Options call({bool forceRefresh = true}) {
    return Options(
      extra: {'forceRefresh': forceRefresh},
      responseType: ResponseType.json,
    );
  }
}
