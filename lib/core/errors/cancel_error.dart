import 'base_error.dart';

class CancelError extends BaseError {
  CancelError() : super('The request was cancelled.');
}
