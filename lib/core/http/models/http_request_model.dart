import 'package:flutter/material.dart';

enum ResType { model, list, type }

enum RequestMethod { get, post, put, patch, delete }

class HttpRequestModel {
  HttpRequestModel({
    required this.url,
    required this.responseType,
    required this.requestMethod,
    this.requestBody,
    this.responseKey,
    this.toJsonFunc,
    this.showLoader,
    this.errorFunc,
    this.isFormData = false,
    this.showPopupOnError = true,
    this.errorContext,
    this.refresh = true,
  });

  final String url;
  final Function(dynamic)? errorFunc;
  final ResType responseType;
  final RequestMethod requestMethod;
  final Map<String, dynamic>? requestBody;
  final Function(dynamic data)? responseKey;
  final Function(dynamic data)? toJsonFunc;
  bool? showLoader;
  bool refresh;
  final bool isFormData;
  final bool showPopupOnError;
  final BuildContext? errorContext;
}
