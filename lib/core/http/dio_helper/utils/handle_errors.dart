import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/errors/not_found_error.dart';
import 'package:portfolio/core/errors/unauthorized_error.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/helpers/global_context.dart';
import 'package:portfolio/core/http/models/result.dart';

@lazySingleton
class HandleErrors {
  bool _isDialogShowing = false;

  bool get isDialogShowing => _isDialogShowing;

  void catchError({
    Response? response,
    required Function(dynamic) errorFunc,
    BuildContext? context,
  }) {
    if (response == null) {
      log('failed response: no response');
      return;
    }

    log('failed response ${response.statusCode}');
    dynamic data = response.data;

    try {
      if (data is String) {
        data = json.decode(data);
      }

      var message = 'Unexpected error';
      if (data is Map) {
        message = (data['msg'] ?? data['message'] ?? message).toString();
        if (response.statusCode != 422) {
          message = (errorFunc(data) ?? message).toString();
        }
      }

      _show(message, context: context);
    } catch (e, st) {
      log('catchError parsing failure: $e\n$st');
      _show(e.toString(), context: context);
    }
  }

  Future<void> _show(String message, {BuildContext? context}) async {
    if (_isDialogShowing) {
      return;
    }

    final ctx = context ?? getIt<GlobalContext>().context();
    if (ctx == null || !ctx.mounted) {
      return;
    }

    _isDialogShowing = true;
    try {
      ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      _isDialogShowing = false;
    }
  }

  MyResult<Response> statusError(
    Response response,
    Function(dynamic) errorFunc,
  ) {
    if (response.statusCode == 401) {
      return MyResult.isError(UnauthorizedError());
    } else if (response.statusCode == 404) {
      return MyResult.isError(NotFoundError());
    } else if (response.statusCode != null && response.statusCode! >= 400) {
      return MyResult.isError(
        NotFoundError(msg: 'Status ${response.statusCode}'),
      );
    }

    return MyResult.isSuccess(response);
  }
}
