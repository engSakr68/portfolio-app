// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MyResult<T> {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MyResult<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MyResult<$T>()';
}


}

/// @nodoc
class $MyResultCopyWith<T,$Res>  {
$MyResultCopyWith(MyResult<T> _, $Res Function(MyResult<T>) __);
}


/// Adds pattern-matching-related methods to [MyResult].
extension MyResultPatterns<T> on MyResult<T> {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( IsSuccess<T> value)?  isSuccess,TResult Function( IsError<T> value)?  isError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case IsSuccess() when isSuccess != null:
return isSuccess(_that);case IsError() when isError != null:
return isError(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( IsSuccess<T> value)  isSuccess,required TResult Function( IsError<T> value)  isError,}){
final _that = this;
switch (_that) {
case IsSuccess():
return isSuccess(_that);case IsError():
return isError(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( IsSuccess<T> value)?  isSuccess,TResult? Function( IsError<T> value)?  isError,}){
final _that = this;
switch (_that) {
case IsSuccess() when isSuccess != null:
return isSuccess(_that);case IsError() when isError != null:
return isError(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T? data)?  isSuccess,TResult Function( BaseError error)?  isError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case IsSuccess() when isSuccess != null:
return isSuccess(_that.data);case IsError() when isError != null:
return isError(_that.error);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T? data)  isSuccess,required TResult Function( BaseError error)  isError,}) {final _that = this;
switch (_that) {
case IsSuccess():
return isSuccess(_that.data);case IsError():
return isError(_that.error);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T? data)?  isSuccess,TResult? Function( BaseError error)?  isError,}) {final _that = this;
switch (_that) {
case IsSuccess() when isSuccess != null:
return isSuccess(_that.data);case IsError() when isError != null:
return isError(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class IsSuccess<T> extends MyResult<T> {
  const IsSuccess([this.data]): super._();
  

 final  T? data;

/// Create a copy of MyResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IsSuccessCopyWith<T, IsSuccess<T>> get copyWith => _$IsSuccessCopyWithImpl<T, IsSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IsSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(data));
}

@override
String toString() {
    return 'MyResult<$T>.isSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $IsSuccessCopyWith<T,$Res> implements $MyResultCopyWith<T, $Res> {
  factory $IsSuccessCopyWith(IsSuccess<T> value, $Res Function(IsSuccess<T>) _then) = _$IsSuccessCopyWithImpl;
@useResult
$Res call({
 T? data
});




}
/// @nodoc
class _$IsSuccessCopyWithImpl<T,$Res>
    implements $IsSuccessCopyWith<T, $Res> {
  _$IsSuccessCopyWithImpl(this._self, this._then);

  final IsSuccess<T> _self;
  final $Res Function(IsSuccess<T>) _then;

/// Create a copy of MyResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(IsSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,
  ));
}


}

/// @nodoc


class IsError<T> extends MyResult<T> {
  const IsError(this.error): super._();
  

 final  BaseError error;

/// Create a copy of MyResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IsErrorCopyWith<T, IsError<T>> get copyWith => _$IsErrorCopyWithImpl<T, IsError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IsError<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'MyResult<$T>.isError(error: $error)';
}


}

/// @nodoc
abstract mixin class $IsErrorCopyWith<T,$Res> implements $MyResultCopyWith<T, $Res> {
  factory $IsErrorCopyWith(IsError<T> value, $Res Function(IsError<T>) _then) = _$IsErrorCopyWithImpl;
@useResult
$Res call({
 BaseError error
});




}
/// @nodoc
class _$IsErrorCopyWithImpl<T,$Res>
    implements $IsErrorCopyWith<T, $Res> {
  _$IsErrorCopyWithImpl(this._self, this._then);

  final IsError<T> _self;
  final $Res Function(IsError<T>) _then;

/// Create a copy of MyResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(IsError<T>(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as BaseError,
  ));
}


}

// dart format on
