import 'package:flutter/material.dart';

class RequestBodyModel {
  RequestBodyModel({
    required this.url,
    required this.errorFunc,
    required this.isFormData,
    this.body = const <String, dynamic>{},
    this.showLoader = true,
    this.forceRefresh = true,
    this.errorContext,
    this.showPopupOnError = true,
  });

  final String url;
  final Function(dynamic) errorFunc;
  final Map<String, dynamic> body;
  final bool showLoader;
  final bool forceRefresh;
  final bool isFormData;
  final bool showPopupOnError;
  final BuildContext? errorContext;
}
