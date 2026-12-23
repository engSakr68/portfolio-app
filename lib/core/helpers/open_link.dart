import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Open a link in the app that handles it, and say so when none does.
Future<void> openLink(BuildContext context, String link) async {
  final messenger = ScaffoldMessenger.of(context);
  bool isOpened;

  try {
    isOpened = await launchUrl(
      Uri.parse(link),
      mode: LaunchMode.externalApplication,
    );
  } on PlatformException {
    isOpened = false;
  }

  if (!isOpened) {
    messenger.showSnackBar(
      const SnackBar(content: Text('No app on this phone can open that link.')),
    );
  }
}
