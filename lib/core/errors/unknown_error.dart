import 'base_error.dart';

class UnknownError extends BaseError {
  UnknownError({this.msg}) : super(msg ?? 'Something went wrong.');

  final String? msg;
}
