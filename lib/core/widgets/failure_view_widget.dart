import 'package:flutter/material.dart';
import 'package:portfolio/core/errors/base_error.dart';

class FailureViewWidget extends StatelessWidget {
  const FailureViewWidget({
    required this.error,
    required this.onRetry,
    super.key,
  });

  final BaseError error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error.message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}
