import 'package:portfolio/core/http/models/result.dart';

mixin ModelToDomainResult {
  MyResult<D> toDomainResult<D, M>(
    MyResult<M> result,
    D Function(M model) map,
  ) {
    return result.when(
      isSuccess: (data) => MyResult.isSuccess(data == null ? null : map(data)),
      isError: MyResult.isError,
    );
  }
}
