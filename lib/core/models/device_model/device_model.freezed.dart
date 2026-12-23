// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceModel {

 Locale get locale; bool get auth; bool get isBundle; bool get isTablet; bool get isSmallPhone; bool get isNetworkConnected; AdaptiveThemeMode get themeMode;
/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceModelCopyWith<DeviceModel> get copyWith => _$DeviceModelCopyWithImpl<DeviceModel>(this as DeviceModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceModel&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.auth, _this.auth) || other.auth == _this.auth)&&(identical(other.isBundle, _this.isBundle) || other.isBundle == _this.isBundle)&&(identical(other.isTablet, _this.isTablet) || other.isTablet == _this.isTablet)&&(identical(other.isSmallPhone, _this.isSmallPhone) || other.isSmallPhone == _this.isSmallPhone)&&(identical(other.isNetworkConnected, _this.isNetworkConnected) || other.isNetworkConnected == _this.isNetworkConnected)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode));
}


@override
int get hashCode {
  final _this = this as DeviceModel;
  return Object.hash(runtimeType,_this.locale,_this.auth,_this.isBundle,_this.isTablet,_this.isSmallPhone,_this.isNetworkConnected,_this.themeMode);
}

@override
String toString() {
  final _this = this as DeviceModel;
  return 'DeviceModel(locale: ${_this.locale}, auth: ${_this.auth}, isBundle: ${_this.isBundle}, isTablet: ${_this.isTablet}, isSmallPhone: ${_this.isSmallPhone}, isNetworkConnected: ${_this.isNetworkConnected}, themeMode: ${_this.themeMode})';
}


}

/// @nodoc
abstract mixin class $DeviceModelCopyWith<$Res>  {
  factory $DeviceModelCopyWith(DeviceModel value, $Res Function(DeviceModel) _then) = _$DeviceModelCopyWithImpl;
@useResult
$Res call({
 Locale locale, bool auth, bool isBundle, bool isTablet, bool isSmallPhone, bool isNetworkConnected, AdaptiveThemeMode themeMode
});




}
/// @nodoc
class _$DeviceModelCopyWithImpl<$Res>
    implements $DeviceModelCopyWith<$Res> {
  _$DeviceModelCopyWithImpl(this._self, this._then);

  final DeviceModel _self;
  final $Res Function(DeviceModel) _then;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locale = null,Object? auth = null,Object? isBundle = null,Object? isTablet = null,Object? isSmallPhone = null,Object? isNetworkConnected = null,Object? themeMode = null,}) {
  return _then(DeviceModel(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as Locale,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as bool,isBundle: null == isBundle ? _self.isBundle : isBundle // ignore: cast_nullable_to_non_nullable
as bool,isTablet: null == isTablet ? _self.isTablet : isTablet // ignore: cast_nullable_to_non_nullable
as bool,isSmallPhone: null == isSmallPhone ? _self.isSmallPhone : isSmallPhone // ignore: cast_nullable_to_non_nullable
as bool,isNetworkConnected: null == isNetworkConnected ? _self.isNetworkConnected : isNetworkConnected // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AdaptiveThemeMode,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceModel].
extension DeviceModelPatterns on DeviceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Locale locale,  bool auth,  bool isBundle,  bool isTablet,  bool isSmallPhone,  bool isNetworkConnected,  AdaptiveThemeMode themeMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that.locale,_that.auth,_that.isBundle,_that.isTablet,_that.isSmallPhone,_that.isNetworkConnected,_that.themeMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Locale locale,  bool auth,  bool isBundle,  bool isTablet,  bool isSmallPhone,  bool isNetworkConnected,  AdaptiveThemeMode themeMode)  $default,) {final _that = this;
switch (_that) {
case _DeviceModel():
return $default(_that.locale,_that.auth,_that.isBundle,_that.isTablet,_that.isSmallPhone,_that.isNetworkConnected,_that.themeMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Locale locale,  bool auth,  bool isBundle,  bool isTablet,  bool isSmallPhone,  bool isNetworkConnected,  AdaptiveThemeMode themeMode)?  $default,) {final _that = this;
switch (_that) {
case _DeviceModel() when $default != null:
return $default(_that.locale,_that.auth,_that.isBundle,_that.isTablet,_that.isSmallPhone,_that.isNetworkConnected,_that.themeMode);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceModel implements DeviceModel {
   _DeviceModel({required this.locale, required this.auth, required this.isBundle, required this.isTablet, required this.isSmallPhone, required this.isNetworkConnected, required this.themeMode});
  

@override final  Locale locale;
@override final  bool auth;
@override final  bool isBundle;
@override final  bool isTablet;
@override final  bool isSmallPhone;
@override final  bool isNetworkConnected;
@override final  AdaptiveThemeMode themeMode;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceModelCopyWith<_DeviceModel> get copyWith => __$DeviceModelCopyWithImpl<_DeviceModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceModel&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.auth, auth) || other.auth == auth)&&(identical(other.isBundle, isBundle) || other.isBundle == isBundle)&&(identical(other.isTablet, isTablet) || other.isTablet == isTablet)&&(identical(other.isSmallPhone, isSmallPhone) || other.isSmallPhone == isSmallPhone)&&(identical(other.isNetworkConnected, isNetworkConnected) || other.isNetworkConnected == isNetworkConnected)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale,auth,isBundle,isTablet,isSmallPhone,isNetworkConnected,themeMode);
}

@override
String toString() {
    return 'DeviceModel(locale: $locale, auth: $auth, isBundle: $isBundle, isTablet: $isTablet, isSmallPhone: $isSmallPhone, isNetworkConnected: $isNetworkConnected, themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class _$DeviceModelCopyWith<$Res> implements $DeviceModelCopyWith<$Res> {
  factory _$DeviceModelCopyWith(_DeviceModel value, $Res Function(_DeviceModel) _then) = __$DeviceModelCopyWithImpl;
@override @useResult
$Res call({
 Locale locale, bool auth, bool isBundle, bool isTablet, bool isSmallPhone, bool isNetworkConnected, AdaptiveThemeMode themeMode
});




}
/// @nodoc
class __$DeviceModelCopyWithImpl<$Res>
    implements _$DeviceModelCopyWith<$Res> {
  __$DeviceModelCopyWithImpl(this._self, this._then);

  final _DeviceModel _self;
  final $Res Function(_DeviceModel) _then;

/// Create a copy of DeviceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? auth = null,Object? isBundle = null,Object? isTablet = null,Object? isSmallPhone = null,Object? isNetworkConnected = null,Object? themeMode = null,}) {
  return _then(_DeviceModel(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as Locale,auth: null == auth ? _self.auth : auth // ignore: cast_nullable_to_non_nullable
as bool,isBundle: null == isBundle ? _self.isBundle : isBundle // ignore: cast_nullable_to_non_nullable
as bool,isTablet: null == isTablet ? _self.isTablet : isTablet // ignore: cast_nullable_to_non_nullable
as bool,isSmallPhone: null == isSmallPhone ? _self.isSmallPhone : isSmallPhone // ignore: cast_nullable_to_non_nullable
as bool,isNetworkConnected: null == isNetworkConnected ? _self.isNetworkConnected : isNetworkConnected // ignore: cast_nullable_to_non_nullable
as bool,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AdaptiveThemeMode,
  ));
}


}

// dart format on
