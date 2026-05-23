// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_bug_report_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitBugReportRequestDto {

 String get bugReportId; String get contactEmail; String get description; String get logContent; String get appVersion; String get platform; String get osVersion; String get deviceModel; List<String> get screenshotFilenames;
/// Create a copy of SubmitBugReportRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitBugReportRequestDtoCopyWith<SubmitBugReportRequestDto> get copyWith => _$SubmitBugReportRequestDtoCopyWithImpl<SubmitBugReportRequestDto>(this as SubmitBugReportRequestDto, _$identity);

  /// Serializes this SubmitBugReportRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitBugReportRequestDto&&(identical(other.bugReportId, bugReportId) || other.bugReportId == bugReportId)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.description, description) || other.description == description)&&(identical(other.logContent, logContent) || other.logContent == logContent)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&const DeepCollectionEquality().equals(other.screenshotFilenames, screenshotFilenames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bugReportId,contactEmail,description,logContent,appVersion,platform,osVersion,deviceModel,const DeepCollectionEquality().hash(screenshotFilenames));

@override
String toString() {
  return 'SubmitBugReportRequestDto(bugReportId: $bugReportId, contactEmail: $contactEmail, description: $description, logContent: $logContent, appVersion: $appVersion, platform: $platform, osVersion: $osVersion, deviceModel: $deviceModel, screenshotFilenames: $screenshotFilenames)';
}


}

/// @nodoc
abstract mixin class $SubmitBugReportRequestDtoCopyWith<$Res>  {
  factory $SubmitBugReportRequestDtoCopyWith(SubmitBugReportRequestDto value, $Res Function(SubmitBugReportRequestDto) _then) = _$SubmitBugReportRequestDtoCopyWithImpl;
@useResult
$Res call({
 String bugReportId, String contactEmail, String description, String logContent, String appVersion, String platform, String osVersion, String deviceModel, List<String> screenshotFilenames
});




}
/// @nodoc
class _$SubmitBugReportRequestDtoCopyWithImpl<$Res>
    implements $SubmitBugReportRequestDtoCopyWith<$Res> {
  _$SubmitBugReportRequestDtoCopyWithImpl(this._self, this._then);

  final SubmitBugReportRequestDto _self;
  final $Res Function(SubmitBugReportRequestDto) _then;

/// Create a copy of SubmitBugReportRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bugReportId = null,Object? contactEmail = null,Object? description = null,Object? logContent = null,Object? appVersion = null,Object? platform = null,Object? osVersion = null,Object? deviceModel = null,Object? screenshotFilenames = null,}) {
  return _then(_self.copyWith(
bugReportId: null == bugReportId ? _self.bugReportId : bugReportId // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logContent: null == logContent ? _self.logContent : logContent // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,screenshotFilenames: null == screenshotFilenames ? _self.screenshotFilenames : screenshotFilenames // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitBugReportRequestDto].
extension SubmitBugReportRequestDtoPatterns on SubmitBugReportRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitBugReportRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitBugReportRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitBugReportRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String bugReportId,  String contactEmail,  String description,  String logContent,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<String> screenshotFilenames)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto() when $default != null:
return $default(_that.bugReportId,_that.contactEmail,_that.description,_that.logContent,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshotFilenames);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String bugReportId,  String contactEmail,  String description,  String logContent,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<String> screenshotFilenames)  $default,) {final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto():
return $default(_that.bugReportId,_that.contactEmail,_that.description,_that.logContent,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshotFilenames);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String bugReportId,  String contactEmail,  String description,  String logContent,  String appVersion,  String platform,  String osVersion,  String deviceModel,  List<String> screenshotFilenames)?  $default,) {final _that = this;
switch (_that) {
case _SubmitBugReportRequestDto() when $default != null:
return $default(_that.bugReportId,_that.contactEmail,_that.description,_that.logContent,_that.appVersion,_that.platform,_that.osVersion,_that.deviceModel,_that.screenshotFilenames);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubmitBugReportRequestDto implements SubmitBugReportRequestDto {
  const _SubmitBugReportRequestDto({required this.bugReportId, required this.contactEmail, required this.description, required this.logContent, required this.appVersion, required this.platform, required this.osVersion, required this.deviceModel, final  List<String> screenshotFilenames = const []}): _screenshotFilenames = screenshotFilenames;
  factory _SubmitBugReportRequestDto.fromJson(Map<String, dynamic> json) => _$SubmitBugReportRequestDtoFromJson(json);

@override final  String bugReportId;
@override final  String contactEmail;
@override final  String description;
@override final  String logContent;
@override final  String appVersion;
@override final  String platform;
@override final  String osVersion;
@override final  String deviceModel;
 final  List<String> _screenshotFilenames;
@override@JsonKey() List<String> get screenshotFilenames {
  if (_screenshotFilenames is EqualUnmodifiableListView) return _screenshotFilenames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screenshotFilenames);
}


/// Create a copy of SubmitBugReportRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitBugReportRequestDtoCopyWith<_SubmitBugReportRequestDto> get copyWith => __$SubmitBugReportRequestDtoCopyWithImpl<_SubmitBugReportRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitBugReportRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitBugReportRequestDto&&(identical(other.bugReportId, bugReportId) || other.bugReportId == bugReportId)&&(identical(other.contactEmail, contactEmail) || other.contactEmail == contactEmail)&&(identical(other.description, description) || other.description == description)&&(identical(other.logContent, logContent) || other.logContent == logContent)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&const DeepCollectionEquality().equals(other._screenshotFilenames, _screenshotFilenames));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bugReportId,contactEmail,description,logContent,appVersion,platform,osVersion,deviceModel,const DeepCollectionEquality().hash(_screenshotFilenames));

@override
String toString() {
  return 'SubmitBugReportRequestDto(bugReportId: $bugReportId, contactEmail: $contactEmail, description: $description, logContent: $logContent, appVersion: $appVersion, platform: $platform, osVersion: $osVersion, deviceModel: $deviceModel, screenshotFilenames: $screenshotFilenames)';
}


}

/// @nodoc
abstract mixin class _$SubmitBugReportRequestDtoCopyWith<$Res> implements $SubmitBugReportRequestDtoCopyWith<$Res> {
  factory _$SubmitBugReportRequestDtoCopyWith(_SubmitBugReportRequestDto value, $Res Function(_SubmitBugReportRequestDto) _then) = __$SubmitBugReportRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String bugReportId, String contactEmail, String description, String logContent, String appVersion, String platform, String osVersion, String deviceModel, List<String> screenshotFilenames
});




}
/// @nodoc
class __$SubmitBugReportRequestDtoCopyWithImpl<$Res>
    implements _$SubmitBugReportRequestDtoCopyWith<$Res> {
  __$SubmitBugReportRequestDtoCopyWithImpl(this._self, this._then);

  final _SubmitBugReportRequestDto _self;
  final $Res Function(_SubmitBugReportRequestDto) _then;

/// Create a copy of SubmitBugReportRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bugReportId = null,Object? contactEmail = null,Object? description = null,Object? logContent = null,Object? appVersion = null,Object? platform = null,Object? osVersion = null,Object? deviceModel = null,Object? screenshotFilenames = null,}) {
  return _then(_SubmitBugReportRequestDto(
bugReportId: null == bugReportId ? _self.bugReportId : bugReportId // ignore: cast_nullable_to_non_nullable
as String,contactEmail: null == contactEmail ? _self.contactEmail : contactEmail // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logContent: null == logContent ? _self.logContent : logContent // ignore: cast_nullable_to_non_nullable
as String,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,osVersion: null == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,screenshotFilenames: null == screenshotFilenames ? _self._screenshotFilenames : screenshotFilenames // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
