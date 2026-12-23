import 'dart:io';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:portfolio/core/http/models/request_body_model.dart';

@lazySingleton
class HandleRequestBody {
  FormData? call(RequestBodyModel params) {
    final body = params.body;
    final formData = FormData.fromMap(body);
    var haveFile = false;

    body.forEach((key, value) {
      if (value is File) {
        haveFile = true;
        formData.files.add(
          MapEntry(
            key,
            MultipartFile.fromFileSync(
              value.path,
              filename: value.path.split('/').last,
            ),
          ),
        );
      } else if (value is List<File>) {
        haveFile = true;
        for (final element in value) {
          formData.files.add(
            MapEntry(
              key,
              MultipartFile.fromFileSync(
                element.path,
                filename: element.path.split('/').last,
              ),
            ),
          );
        }
      }
    });

    return (haveFile || params.isFormData) ? formData : null;
  }
}
