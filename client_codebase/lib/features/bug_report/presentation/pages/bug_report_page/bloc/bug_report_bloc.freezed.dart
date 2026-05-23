// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bug_report_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BugReportBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BugReportBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BugReportBlocEvent()';
}


}

/// @nodoc
class $BugReportBlocEventCopyWith<$Res>  {
$BugReportBlocEventCopyWith(BugReportBlocEvent _, $Res Function(BugReportBlocEvent) __);
}


/// Adds pattern-matching-related methods to [BugReportBlocEvent].
extension BugReportBlocEventPatterns on BugReportBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AddScreenshot value)?  addScreenshot,TResult Function( _RemoveScreenshot value)?  removeScreenshot,TResult Function( _SubmitBugReport value)?  submitBugReport,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddScreenshot() when addScreenshot != null:
return addScreenshot(_that);case _RemoveScreenshot() when removeScreenshot != null:
return removeScreenshot(_that);case _SubmitBugReport() when submitBugReport != null:
return submitBugReport(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AddScreenshot value)  addScreenshot,required TResult Function( _RemoveScreenshot value)  removeScreenshot,required TResult Function( _SubmitBugReport value)  submitBugReport,}){
final _that = this;
switch (_that) {
case _AddScreenshot():
return addScreenshot(_that);case _RemoveScreenshot():
return removeScreenshot(_that);case _SubmitBugReport():
return submitBugReport(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AddScreenshot value)?  addScreenshot,TResult? Function( _RemoveScreenshot value)?  removeScreenshot,TResult? Function( _SubmitBugReport value)?  submitBugReport,}){
final _that = this;
switch (_that) {
case _AddScreenshot() when addScreenshot != null:
return addScreenshot(_that);case _RemoveScreenshot() when removeScreenshot != null:
return removeScreenshot(_that);case _SubmitBugReport() when submitBugReport != null:
return submitBugReport(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint8List imageData,  String contentType)?  addScreenshot,TResult Function( int index)?  removeScreenshot,TResult Function( BugReportSubmitDto dto)?  submitBugReport,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddScreenshot() when addScreenshot != null:
return addScreenshot(_that.imageData,_that.contentType);case _RemoveScreenshot() when removeScreenshot != null:
return removeScreenshot(_that.index);case _SubmitBugReport() when submitBugReport != null:
return submitBugReport(_that.dto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint8List imageData,  String contentType)  addScreenshot,required TResult Function( int index)  removeScreenshot,required TResult Function( BugReportSubmitDto dto)  submitBugReport,}) {final _that = this;
switch (_that) {
case _AddScreenshot():
return addScreenshot(_that.imageData,_that.contentType);case _RemoveScreenshot():
return removeScreenshot(_that.index);case _SubmitBugReport():
return submitBugReport(_that.dto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint8List imageData,  String contentType)?  addScreenshot,TResult? Function( int index)?  removeScreenshot,TResult? Function( BugReportSubmitDto dto)?  submitBugReport,}) {final _that = this;
switch (_that) {
case _AddScreenshot() when addScreenshot != null:
return addScreenshot(_that.imageData,_that.contentType);case _RemoveScreenshot() when removeScreenshot != null:
return removeScreenshot(_that.index);case _SubmitBugReport() when submitBugReport != null:
return submitBugReport(_that.dto);case _:
  return null;

}
}

}

/// @nodoc


class _AddScreenshot implements BugReportBlocEvent {
  const _AddScreenshot({required this.imageData, required this.contentType});
  

 final  Uint8List imageData;
 final  String contentType;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddScreenshotCopyWith<_AddScreenshot> get copyWith => __$AddScreenshotCopyWithImpl<_AddScreenshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddScreenshot&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'BugReportBlocEvent.addScreenshot(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$AddScreenshotCopyWith<$Res> implements $BugReportBlocEventCopyWith<$Res> {
  factory _$AddScreenshotCopyWith(_AddScreenshot value, $Res Function(_AddScreenshot) _then) = __$AddScreenshotCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class __$AddScreenshotCopyWithImpl<$Res>
    implements _$AddScreenshotCopyWith<$Res> {
  __$AddScreenshotCopyWithImpl(this._self, this._then);

  final _AddScreenshot _self;
  final $Res Function(_AddScreenshot) _then;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_AddScreenshot(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveScreenshot implements BugReportBlocEvent {
  const _RemoveScreenshot({required this.index});
  

 final  int index;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveScreenshotCopyWith<_RemoveScreenshot> get copyWith => __$RemoveScreenshotCopyWithImpl<_RemoveScreenshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveScreenshot&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'BugReportBlocEvent.removeScreenshot(index: $index)';
}


}

/// @nodoc
abstract mixin class _$RemoveScreenshotCopyWith<$Res> implements $BugReportBlocEventCopyWith<$Res> {
  factory _$RemoveScreenshotCopyWith(_RemoveScreenshot value, $Res Function(_RemoveScreenshot) _then) = __$RemoveScreenshotCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$RemoveScreenshotCopyWithImpl<$Res>
    implements _$RemoveScreenshotCopyWith<$Res> {
  __$RemoveScreenshotCopyWithImpl(this._self, this._then);

  final _RemoveScreenshot _self;
  final $Res Function(_RemoveScreenshot) _then;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_RemoveScreenshot(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SubmitBugReport implements BugReportBlocEvent {
  const _SubmitBugReport({required this.dto});
  

 final  BugReportSubmitDto dto;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitBugReportCopyWith<_SubmitBugReport> get copyWith => __$SubmitBugReportCopyWithImpl<_SubmitBugReport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitBugReport&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'BugReportBlocEvent.submitBugReport(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$SubmitBugReportCopyWith<$Res> implements $BugReportBlocEventCopyWith<$Res> {
  factory _$SubmitBugReportCopyWith(_SubmitBugReport value, $Res Function(_SubmitBugReport) _then) = __$SubmitBugReportCopyWithImpl;
@useResult
$Res call({
 BugReportSubmitDto dto
});




}
/// @nodoc
class __$SubmitBugReportCopyWithImpl<$Res>
    implements _$SubmitBugReportCopyWith<$Res> {
  __$SubmitBugReportCopyWithImpl(this._self, this._then);

  final _SubmitBugReport _self;
  final $Res Function(_SubmitBugReport) _then;

/// Create a copy of BugReportBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_SubmitBugReport(
dto: null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as BugReportSubmitDto,
  ));
}


}

/// @nodoc
mixin _$BugReportBlocState {

 BugReportStatus get status; List<PickedImageResult> get screenshots; String? get reportId;
/// Create a copy of BugReportBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BugReportBlocStateCopyWith<BugReportBlocState> get copyWith => _$BugReportBlocStateCopyWithImpl<BugReportBlocState>(this as BugReportBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BugReportBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.screenshots, screenshots)&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(screenshots),reportId);

@override
String toString() {
  return 'BugReportBlocState(status: $status, screenshots: $screenshots, reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class $BugReportBlocStateCopyWith<$Res>  {
  factory $BugReportBlocStateCopyWith(BugReportBlocState value, $Res Function(BugReportBlocState) _then) = _$BugReportBlocStateCopyWithImpl;
@useResult
$Res call({
 BugReportStatus status, List<PickedImageResult> screenshots, String? reportId
});




}
/// @nodoc
class _$BugReportBlocStateCopyWithImpl<$Res>
    implements $BugReportBlocStateCopyWith<$Res> {
  _$BugReportBlocStateCopyWithImpl(this._self, this._then);

  final BugReportBlocState _self;
  final $Res Function(BugReportBlocState) _then;

/// Create a copy of BugReportBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? screenshots = null,Object? reportId = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BugReportStatus,screenshots: null == screenshots ? _self.screenshots : screenshots // ignore: cast_nullable_to_non_nullable
as List<PickedImageResult>,reportId: freezed == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BugReportBlocState].
extension BugReportBlocStatePatterns on BugReportBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BugReportBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BugReportBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BugReportBlocState value)  $default,){
final _that = this;
switch (_that) {
case _BugReportBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BugReportBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _BugReportBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BugReportStatus status,  List<PickedImageResult> screenshots,  String? reportId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BugReportBlocState() when $default != null:
return $default(_that.status,_that.screenshots,_that.reportId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BugReportStatus status,  List<PickedImageResult> screenshots,  String? reportId)  $default,) {final _that = this;
switch (_that) {
case _BugReportBlocState():
return $default(_that.status,_that.screenshots,_that.reportId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BugReportStatus status,  List<PickedImageResult> screenshots,  String? reportId)?  $default,) {final _that = this;
switch (_that) {
case _BugReportBlocState() when $default != null:
return $default(_that.status,_that.screenshots,_that.reportId);case _:
  return null;

}
}

}

/// @nodoc


class _BugReportBlocState implements BugReportBlocState {
  const _BugReportBlocState({this.status = BugReportStatus.initial, final  List<PickedImageResult> screenshots = const [], this.reportId}): _screenshots = screenshots;
  

@override@JsonKey() final  BugReportStatus status;
 final  List<PickedImageResult> _screenshots;
@override@JsonKey() List<PickedImageResult> get screenshots {
  if (_screenshots is EqualUnmodifiableListView) return _screenshots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screenshots);
}

@override final  String? reportId;

/// Create a copy of BugReportBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BugReportBlocStateCopyWith<_BugReportBlocState> get copyWith => __$BugReportBlocStateCopyWithImpl<_BugReportBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BugReportBlocState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._screenshots, _screenshots)&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_screenshots),reportId);

@override
String toString() {
  return 'BugReportBlocState(status: $status, screenshots: $screenshots, reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class _$BugReportBlocStateCopyWith<$Res> implements $BugReportBlocStateCopyWith<$Res> {
  factory _$BugReportBlocStateCopyWith(_BugReportBlocState value, $Res Function(_BugReportBlocState) _then) = __$BugReportBlocStateCopyWithImpl;
@override @useResult
$Res call({
 BugReportStatus status, List<PickedImageResult> screenshots, String? reportId
});




}
/// @nodoc
class __$BugReportBlocStateCopyWithImpl<$Res>
    implements _$BugReportBlocStateCopyWith<$Res> {
  __$BugReportBlocStateCopyWithImpl(this._self, this._then);

  final _BugReportBlocState _self;
  final $Res Function(_BugReportBlocState) _then;

/// Create a copy of BugReportBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? screenshots = null,Object? reportId = freezed,}) {
  return _then(_BugReportBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BugReportStatus,screenshots: null == screenshots ? _self._screenshots : screenshots // ignore: cast_nullable_to_non_nullable
as List<PickedImageResult>,reportId: freezed == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
