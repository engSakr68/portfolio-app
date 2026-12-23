import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// The copy that ships with the app, without images so tests stay offline.
Map<String, dynamic> builtInFeed() {
  final feed =
      jsonDecode(File('assets/data/portfolio.json').readAsStringSync())
          as Map<String, dynamic>;

  (feed['profile'] as Map<String, dynamic>)['photo_url'] = null;

  for (final app in feed['apps'] as List<dynamic>) {
    (app as Map<String, dynamic>)
      ..['icon_url'] = null
      ..['screenshot_urls'] = <String>[];
  }

  for (final job in feed['experience'] as List<dynamic>) {
    (job as Map<String, dynamic>)['logo_url'] = null;
  }

  return feed;
}

/// A website that answers every request with [feed].
Dio websiteWith(Map<String, dynamic> feed) => dioAnswering(
  (_) async => ResponseBody.fromString(
    jsonEncode(feed),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  ),
);

/// A website that can't be reached.
Dio get offlineWebsite => dioAnswering(
  (options) async => throw DioException(
    requestOptions: options,
    type: DioExceptionType.connectionError,
    message: 'No connection',
  ),
);

/// A website that answers with [status] and [body].
Dio websiteAnswering(int status, String body) => dioAnswering(
  (_) async => ResponseBody.fromString(
    body,
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  ),
);

/// A connection where [respond] answers every request.
Dio dioAnswering(
  Future<ResponseBody> Function(RequestOptions options) respond,
) {
  final dio = Dio(
    BaseOptions(responseType: ResponseType.json, validateStatus: (_) => true),
  );
  dio.httpClientAdapter = _Adapter(respond);
  return dio;
}

class _Adapter implements HttpClientAdapter {
  _Adapter(this.respond);

  final Future<ResponseBody> Function(RequestOptions options) respond;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}
