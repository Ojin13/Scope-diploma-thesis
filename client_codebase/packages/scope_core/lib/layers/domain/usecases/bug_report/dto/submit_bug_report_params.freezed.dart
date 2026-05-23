// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_bug_report_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubmitBugReportParams {

 String get contactEmail; String get description; String get appVersion; String get platform; String get osVersion; String get deviceModel; List<BugReportScreenshot> get screenshots;
/// Create a copy of SubmitBugReportParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitBugReportParamsCopyWith<SubmitBugReportParams> get copyWith => _$SubmitBugReportParamsCopyWithImpl<SubmitBugReportParams>(this as SubmitBugReportParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitBugReportParams&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.description, description) || other.description == description)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&const DeepCollectionEquality().equals(other.screenshots, screenshots));
}


@override
int get hashCode => Object.hash(runtimeType,contactEmail,description,appVersion,platform,osVersion,deviceModel,const DeepCollectionEquality().hash(screenshots));

@override
String toString() {
  return 'SubmitBugReportParams(contactEmail: $contactEmail, description: $description, appVersion: $appVersion, platform: $platform, osVersion: $osVersion, deviceModel: $deviceModel, screenshots: $screenshots)';
}


}

/// @nodoc
abstract mixin class $SubmitBugReportParamsCopyWith<$Res>  {
  factory $SubmitBugReportParamsCopyWith(SubmitBugReportParams value, $Res Function(SubmitBugReportParams) _then) = _$SubmitBugReportParamsCopyWithImpl;
@useResult
$Res call({
 String contactEmail, String description, String appVersion, String platform, String osVersion, String deviceModel, List<BugReportScreenshot> screenshots
});




}
/// @nodoc
class _$SubmitBugReportParamsCopyWithImpl<$Res>
    implements $SubmitBugReportParamsCopyWith<$Res> {
  _$SubmitBugReportParamsCopyWithImpl(this._self, this._then);

  final SubmitBugReportParams _self;
  final $Res Function(SubmitBugReportParams) _then;

/// Create a copy of SubmitBugReportParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contactEmail = null,Object? description = null,Object? appVersion = null,Object? platform = null,Object? osVersion = null,Object? deviceModel = null,Object? screenshots = null,}) {
  return _then(_self.copyWith(
contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,screenshots: null == screenshots ? _self.screenshots : screenshots // ignore: cast_nullable_to_non_nullable
as List<BugReportScreenshot>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitBugReportParams].
extension SubmitBugReportParamsPatterns on SubmitBugReportParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitBugReportParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitBugReportParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitBugReportParams value)  $default,){
final _that = this;
switch (_that) {
case _SubmitBugReportParams():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitBugReportParams value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitBugReportParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contactEmail,  String description,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<BugReportScreenshot> screenshots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitBugReportParams() when $default != null:
return $default(_that.contactEmail,_that.description,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contactEmail,  String description,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<BugReportScreenshot> screenshots)  $default,) {final _that = this;
switch (_that) {
case _SubmitBugReportParams():
return $default(_that.contactEmail,_that.description,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshots);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contactEmail,  String description,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<BugReportScreenshot> screenshots)?  $default,) {final _that = this;
switch (_that) {
case _SubmitBugReportParams() when $default != null:
return $default(_that.contactEmail,_that.description,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshots);case _:
  return null;

}
}

}

/// @nodoc


class _SubmitBugReportParams implements SubmitBugReportParams {
  const _SubmitBugReportParams({required this.contactEmail, required this.description, required this.appVersion, required this.platform, required this.osVersion, required this.deviceModel, final  List<BugReportScreenshot> screenshots = const []}): _screenshots = screenshots;
  

@override final  String contactEmail;
@override final  String description;
@override final  String appVersion;
@override final  String platform;
@override final  String osVersion;
@override final  String deviceModel;
 final  List<BugReportScreenshot> _screenshots;
@override@JsonKey() List<BugReportScreenshot> get screenshots {
  if (_screenshots is EqualUnmodifiableListView) return _screenshots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screenshots);
}


/// Create a copy of SubmitBugReportParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitBugReportParamsCopyWith<_SubmitBugReportParams> get copyWith => __$SubmitBugReportParamsCopyWithImpl<_SubmitBugReportParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitBugReportParams&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.description, description) || other.description == description)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&const DeepCollectionEquality().equals(other._screenshots, _screenshots));
}


@override
int get hashCode => Object.hash(runtimeType,contactEmail,description,appVersion,platform,osVersion,deviceModel,const DeepCollectionEquality().hash(_screenshots));

@override
String toString() {
  return 'SubmitBugReportParams(contactEmail: $contactEmail, description: $description, appVersion: $appVersion, platform: $platform, osVersion: $osVersion, deviceModel: $deviceModel, screenshots: $screenshots)';
}


}

/// @nodoc
abstract mixin class _$SubmitBugReportParamsCopyWith<$Res> implements $SubmitBugReportParamsCopyWith<$Res> {
  factory _$SubmitBugReportParamsCopyWith(_SubmitBugReportParams value, $Res Function(_SubmitBugReportParams) _then) = __$SubmitBugReportParamsCopyWithImpl;
@override @useResult
$Res call({
 String contactEmail, String description, String appVersion, String platform, String osVersion, String deviceModel, List<BugReportScreenshot> screenshots
});




}
/// @nodoc
class __$SubmitBugReportParamsCopyWithImpl<$Res>
    implements _$SubmitBugReportParamsCopyWith<$Res> {
  __$SubmitBugReportParamsCopyWithImpl(this._self, this._then);

  final _SubmitBugReportParams _self;
  final $Res Function(_SubmitBugReportParams) _then;

/// Create a copy of SubmitBugReportParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contactEmail = null,Object? description = null,Object? appVersion = null,Object? platform = null,Object? osVersion = null,Object? deviceModel = null,Object? screenshots = null,}) {
  return _then(_SubmitBugReportParams(
contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,screenshots: null == screenshots ? _self._screenshots : screenshots // ignore: cast_nullable_to_non_nullable
as List<BugReportScreenshot>,
  ));
}


}

// dart format on
