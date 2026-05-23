// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_publish_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitPublishBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPublishBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitPublishBlocEvent()';
}


}

/// @nodoc
class $HabitPublishBlocEventCopyWith<$Res>  {
$HabitPublishBlocEventCopyWith(HabitPublishBlocEvent _, $Res Function(HabitPublishBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitPublishBlocEvent].
extension HabitPublishBlocEventPatterns on HabitPublishBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SelectImageEvent value)?  selectImage,TResult Function( _PublishHabitEvent value)?  publishHabit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SelectImageEvent() when selectImage != null:
return selectImage(_that);case _PublishHabitEvent() when publishHabit != null:
return publishHabit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SelectImageEvent value)  selectImage,required TResult Function( _PublishHabitEvent value)  publishHabit,}){
final _that = this;
switch (_that) {
case _SelectImageEvent():
return selectImage(_that);case _PublishHabitEvent():
return publishHabit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SelectImageEvent value)?  selectImage,TResult? Function( _PublishHabitEvent value)?  publishHabit,}){
final _that = this;
switch (_that) {
case _SelectImageEvent() when selectImage != null:
return selectImage(_that);case _PublishHabitEvent() when publishHabit != null:
return publishHabit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint8List imageData,  String contentType)?  selectImage,TResult Function( Habit habit)?  publishHabit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SelectImageEvent() when selectImage != null:
return selectImage(_that.imageData,_that.contentType);case _PublishHabitEvent() when publishHabit != null:
return publishHabit(_that.habit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint8List imageData,  String contentType)  selectImage,required TResult Function( Habit habit)  publishHabit,}) {final _that = this;
switch (_that) {
case _SelectImageEvent():
return selectImage(_that.imageData,_that.contentType);case _PublishHabitEvent():
return publishHabit(_that.habit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint8List imageData,  String contentType)?  selectImage,TResult? Function( Habit habit)?  publishHabit,}) {final _that = this;
switch (_that) {
case _SelectImageEvent() when selectImage != null:
return selectImage(_that.imageData,_that.contentType);case _PublishHabitEvent() when publishHabit != null:
return publishHabit(_that.habit);case _:
  return null;

}
}

}

/// @nodoc


class _SelectImageEvent implements HabitPublishBlocEvent {
  const _SelectImageEvent({required this.imageData, required this.contentType});
  

 final  Uint8List imageData;
 final  String contentType;

/// Create a copy of HabitPublishBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectImageEventCopyWith<_SelectImageEvent> get copyWith => __$SelectImageEventCopyWithImpl<_SelectImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectImageEvent&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'HabitPublishBlocEvent.selectImage(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$SelectImageEventCopyWith<$Res> implements $HabitPublishBlocEventCopyWith<$Res> {
  factory _$SelectImageEventCopyWith(_SelectImageEvent value, $Res Function(_SelectImageEvent) _then) = __$SelectImageEventCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class __$SelectImageEventCopyWithImpl<$Res>
    implements _$SelectImageEventCopyWith<$Res> {
  __$SelectImageEventCopyWithImpl(this._self, this._then);

  final _SelectImageEvent _self;
  final $Res Function(_SelectImageEvent) _then;

/// Create a copy of HabitPublishBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_SelectImageEvent(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PublishHabitEvent implements HabitPublishBlocEvent {
  const _PublishHabitEvent({required this.habit});
  

 final  Habit habit;

/// Create a copy of HabitPublishBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishHabitEventCopyWith<_PublishHabitEvent> get copyWith => __$PublishHabitEventCopyWithImpl<_PublishHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitPublishBlocEvent.publishHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$PublishHabitEventCopyWith<$Res> implements $HabitPublishBlocEventCopyWith<$Res> {
  factory _$PublishHabitEventCopyWith(_PublishHabitEvent value, $Res Function(_PublishHabitEvent) _then) = __$PublishHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$PublishHabitEventCopyWithImpl<$Res>
    implements _$PublishHabitEventCopyWith<$Res> {
  __$PublishHabitEventCopyWithImpl(this._self, this._then);

  final _PublishHabitEvent _self;
  final $Res Function(_PublishHabitEvent) _then;

/// Create a copy of HabitPublishBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_PublishHabitEvent(
habit: null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitPublishBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res> get habit {
  
  return $HabitCopyWith<$Res>(_self.habit, (value) {
    return _then(_self.copyWith(habit: value));
  });
}
}

/// @nodoc
mixin _$HabitPublishBlocState {

 HabitPublishBlocStatus get blocStatus; String? get premadeHabitId; String? get errorMessage; Uint8List? get selectedImageData; String? get selectedImageContentType;
/// Create a copy of HabitPublishBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitPublishBlocStateCopyWith<HabitPublishBlocState> get copyWith => _$HabitPublishBlocStateCopyWithImpl<HabitPublishBlocState>(this as HabitPublishBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitPublishBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.selectedImageData, selectedImageData)&&(identical(other.selectedImageContentType, selectedImageContentType) || other.selectedImageContentType == selectedImageContentType));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,premadeHabitId,errorMessage,const DeepCollectionEquality().hash(selectedImageData),selectedImageContentType);

@override
String toString() {
  return 'HabitPublishBlocState(blocStatus: $blocStatus, premadeHabitId: $premadeHabitId, errorMessage: $errorMessage, selectedImageData: $selectedImageData, selectedImageContentType: $selectedImageContentType)';
}


}

/// @nodoc
abstract mixin class $HabitPublishBlocStateCopyWith<$Res>  {
  factory $HabitPublishBlocStateCopyWith(HabitPublishBlocState value, $Res Function(HabitPublishBlocState) _then) = _$HabitPublishBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitPublishBlocStatus blocStatus, String? premadeHabitId, String? errorMessage, Uint8List? selectedImageData, String? selectedImageContentType
});




}
/// @nodoc
class _$HabitPublishBlocStateCopyWithImpl<$Res>
    implements $HabitPublishBlocStateCopyWith<$Res> {
  _$HabitPublishBlocStateCopyWithImpl(this._self, this._then);

  final HabitPublishBlocState _self;
  final $Res Function(HabitPublishBlocState) _then;

/// Create a copy of HabitPublishBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? premadeHabitId = freezed,Object? errorMessage = freezed,Object? selectedImageData = freezed,Object? selectedImageContentType = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitPublishBlocStatus,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedImageData: freezed == selectedImageData ? _self.selectedImageData : selectedImageData // ignore: cast_nullable_to_non_nullable
as Uint8List?,selectedImageContentType: freezed == selectedImageContentType ? _self.selectedImageContentType : selectedImageContentType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitPublishBlocState].
extension HabitPublishBlocStatePatterns on HabitPublishBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitPublishBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitPublishBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitPublishBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitPublishBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitPublishBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitPublishBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitPublishBlocStatus blocStatus,  String? premadeHabitId,  String? errorMessage,  Uint8List? selectedImageData,  String? selectedImageContentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitPublishBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeHabitId,_that.errorMessage,_that.selectedImageData,_that.selectedImageContentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitPublishBlocStatus blocStatus,  String? premadeHabitId,  String? errorMessage,  Uint8List? selectedImageData,  String? selectedImageContentType)  $default,) {final _that = this;
switch (_that) {
case _HabitPublishBlocState():
return $default(_that.blocStatus,_that.premadeHabitId,_that.errorMessage,_that.selectedImageData,_that.selectedImageContentType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitPublishBlocStatus blocStatus,  String? premadeHabitId,  String? errorMessage,  Uint8List? selectedImageData,  String? selectedImageContentType)?  $default,) {final _that = this;
switch (_that) {
case _HabitPublishBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeHabitId,_that.errorMessage,_that.selectedImageData,_that.selectedImageContentType);case _:
  return null;

}
}

}

/// @nodoc


class _HabitPublishBlocState implements HabitPublishBlocState {
  const _HabitPublishBlocState({this.blocStatus = HabitPublishBlocStatus.initial, this.premadeHabitId, this.errorMessage, this.selectedImageData, this.selectedImageContentType});
  

@override@JsonKey() final  HabitPublishBlocStatus blocStatus;
@override final  String? premadeHabitId;
@override final  String? errorMessage;
@override final  Uint8List? selectedImageData;
@override final  String? selectedImageContentType;

/// Create a copy of HabitPublishBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitPublishBlocStateCopyWith<_HabitPublishBlocState> get copyWith => __$HabitPublishBlocStateCopyWithImpl<_HabitPublishBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitPublishBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&const DeepCollectionEquality().equals(other.selectedImageData, selectedImageData)&&(identical(other.selectedImageContentType, selectedImageContentType) || other.selectedImageContentType == selectedImageContentType));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,premadeHabitId,errorMessage,const DeepCollectionEquality().hash(selectedImageData),selectedImageContentType);

@override
String toString() {
  return 'HabitPublishBlocState(blocStatus: $blocStatus, premadeHabitId: $premadeHabitId, errorMessage: $errorMessage, selectedImageData: $selectedImageData, selectedImageContentType: $selectedImageContentType)';
}


}

/// @nodoc
abstract mixin class _$HabitPublishBlocStateCopyWith<$Res> implements $HabitPublishBlocStateCopyWith<$Res> {
  factory _$HabitPublishBlocStateCopyWith(_HabitPublishBlocState value, $Res Function(_HabitPublishBlocState) _then) = __$HabitPublishBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitPublishBlocStatus blocStatus, String? premadeHabitId, String? errorMessage, Uint8List? selectedImageData, String? selectedImageContentType
});




}
/// @nodoc
class __$HabitPublishBlocStateCopyWithImpl<$Res>
    implements _$HabitPublishBlocStateCopyWith<$Res> {
  __$HabitPublishBlocStateCopyWithImpl(this._self, this._then);

  final _HabitPublishBlocState _self;
  final $Res Function(_HabitPublishBlocState) _then;

/// Create a copy of HabitPublishBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? premadeHabitId = freezed,Object? errorMessage = freezed,Object? selectedImageData = freezed,Object? selectedImageContentType = freezed,}) {
  return _then(_HabitPublishBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitPublishBlocStatus,premadeHabitId: freezed == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,selectedImageData: freezed == selectedImageData ? _self.selectedImageData : selectedImageData // ignore: cast_nullable_to_non_nullable
as Uint8List?,selectedImageContentType: freezed == selectedImageContentType ? _self.selectedImageContentType : selectedImageContentType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
