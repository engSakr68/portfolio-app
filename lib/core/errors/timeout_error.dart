import 'base_error.dart';

class TimeoutError extends BaseError {
  TimeoutError() : super('The request timed out.');
}
