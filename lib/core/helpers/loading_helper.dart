import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:injectable/injectable.dart';

@singleton
class LoadingHelper {
  final int _loadingTimeOutInSecond = 15;

  void showLoadingDialog({bool dismissOnTap = false}) {
    if (!EasyLoading.isShow) {
      EasyLoading.show(
        maskType: EasyLoadingMaskType.clear,
        dismissOnTap: dismissOnTap,
      );
      Future.delayed(Duration(seconds: _loadingTimeOutInSecond), dismissDialog);
    }
  }

  void dismissDialog() {
    EasyLoading.dismiss();
  }
}

class LoadingDialogOverly extends StatelessWidget {
  const LoadingDialogOverly({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
