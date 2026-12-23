import 'base_error.dart';

class CustomError extends BaseError {
  CustomError({required this.msg}) : super(msg);

  final String msg;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is CustomError &&
          runtimeType == other.runtimeType;

  @override
  int get hashCode => super.hashCode ^ msg.hashCode;
}
