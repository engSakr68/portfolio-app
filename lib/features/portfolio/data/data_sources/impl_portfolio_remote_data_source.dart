import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:portfolio/core/http/generic_http/api_names.dart';
import 'package:portfolio/core/http/generic_http/generic_http.dart';
import 'package:portfolio/core/http/models/http_request_model.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_remote_data_source.dart';

@Injectable(as: PortfolioRemoteDataSource)
class ImplPortfolioRemoteDataSource extends PortfolioRemoteDataSource {
  @override
  Future<MyResult<Map<String, dynamic>>> getPortfolio() async {
    final result = await GenericHttpImpl<dynamic>()(
      HttpRequestModel(
        url: ApiNames.portfolio,
        requestMethod: RequestMethod.get,
        responseType: ResType.type,
        responseKey: (data) => data,
        showLoader: false,
        showPopupOnError: false,
        errorFunc: (json) => json,
      ),
    );

    return result.when(
      isSuccess: (data) {
        var body = data;
        if (body is String) {
          try {
            body = jsonDecode(body);
          } on FormatException {
            return MyResult.unknownError();
          }
        }
        if (body is Map<String, dynamic>) {
          return MyResult.isSuccess(body);
        }
        if (body is Map) {
          return MyResult.isSuccess(Map<String, dynamic>.from(body));
        }
        return MyResult.unknownError();
      },
      isError: MyResult.isError,
    );
  }
}
