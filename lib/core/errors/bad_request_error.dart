import 'base_error.dart';

class BadRequestError extends BaseError {
  BadRequestError({this.msg}) : super(msg ?? 'Bad request.');

  final String? msg;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is BadRequestError &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => super.hashCode ^ message.hashCode;
}
