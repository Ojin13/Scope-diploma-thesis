// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_modification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitModificationBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitModificationBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitModificationBlocEvent()';
}


}

/// @nodoc
class $HabitModificationBlocEventCopyWith<$Res>  {
$HabitModificationBlocEventCopyWith(HabitModificationBlocEvent _, $Res Function(HabitModificationBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitModificationBlocEvent].
extension HabitModificationBlocEventPatterns on HabitModificationBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _DeleteHabitEvent value)?  deleteHabit,TResult Function( _ResetHabitEvent value)?  resetHabit,TResult Function( _UnlinkPremadeHabitEvent value)?  unlinkPremadeHabit,TResult Function( _LoadHabitsEvent value)?  loadHabits,TResult Function( _SelectBannerImageEvent value)?  selectBannerImage,TResult Function( _UploadBannerImageEvent value)?  uploadBannerImage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that);case _LoadHabitsEvent() when loadHabits != null:
return loadHabits(_that);case _SelectBannerImageEvent() when selectBannerImage != null:
return selectBannerImage(_that);case _UploadBannerImageEvent() when uploadBannerImage != null:
return uploadBannerImage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _DeleteHabitEvent value)  deleteHabit,required TResult Function( _ResetHabitEvent value)  resetHabit,required TResult Function( _UnlinkPremadeHabitEvent value)  unlinkPremadeHabit,required TResult Function( _LoadHabitsEvent value)  loadHabits,required TResult Function( _SelectBannerImageEvent value)  selectBannerImage,required TResult Function( _UploadBannerImageEvent value)  uploadBannerImage,}){
final _that = this;
switch (_that) {
case _DeleteHabitEvent():
return deleteHabit(_that);case _ResetHabitEvent():
return resetHabit(_that);case _UnlinkPremadeHabitEvent():
return unlinkPremadeHabit(_that);case _LoadHabitsEvent():
return loadHabits(_that);case _SelectBannerImageEvent():
return selectBannerImage(_that);case _UploadBannerImageEvent():
return uploadBannerImage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _DeleteHabitEvent value)?  deleteHabit,TResult? Function( _ResetHabitEvent value)?  resetHabit,TResult? Function( _UnlinkPremadeHabitEvent value)?  unlinkPremadeHabit,TResult? Function( _LoadHabitsEvent value)?  loadHabits,TResult? Function( _SelectBannerImageEvent value)?  selectBannerImage,TResult? Function( _UploadBannerImageEvent value)?  uploadBannerImage,}){
final _that = this;
switch (_that) {
case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that);case _LoadHabitsEvent() when loadHabits != null:
return loadHabits(_that);case _SelectBannerImageEvent() when selectBannerImage != null:
return selectBannerImage(_that);case _UploadBannerImageEvent() when uploadBannerImage != null:
return uploadBannerImage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Habit habit)?  deleteHabit,TResult Function( Habit habit)?  resetHabit,TResult Function( Habit habit)?  unlinkPremadeHabit,TResult Function( String? existingHabitId,  String? premadeHabitIdToUpdate)?  loadHabits,TResult Function( Uint8List imageData,  String contentType)?  selectBannerImage,TResult Function( String premadeHabitId)?  uploadBannerImage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that.habit);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that.habit);case _LoadHabitsEvent() when loadHabits != null:
return loadHabits(_that.existingHabitId,_that.premadeHabitIdToUpdate);case _SelectBannerImageEvent() when selectBannerImage != null:
return selectBannerImage(_that.imageData,_that.contentType);case _UploadBannerImageEvent() when uploadBannerImage != null:
return uploadBannerImage(_that.premadeHabitId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Habit habit)  deleteHabit,required TResult Function( Habit habit)  resetHabit,required TResult Function( Habit habit)  unlinkPremadeHabit,required TResult Function( String? existingHabitId,  String? premadeHabitIdToUpdate)  loadHabits,required TResult Function( Uint8List imageData,  String contentType)  selectBannerImage,required TResult Function( String premadeHabitId)  uploadBannerImage,}) {final _that = this;
switch (_that) {
case _DeleteHabitEvent():
return deleteHabit(_that.habit);case _ResetHabitEvent():
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent():
return unlinkPremadeHabit(_that.habit);case _LoadHabitsEvent():
return loadHabits(_that.existingHabitId,_that.premadeHabitIdToUpdate);case _SelectBannerImageEvent():
return selectBannerImage(_that.imageData,_that.contentType);case _UploadBannerImageEvent():
return uploadBannerImage(_that.premadeHabitId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Habit habit)?  deleteHabit,TResult? Function( Habit habit)?  resetHabit,TResult? Function( Habit habit)?  unlinkPremadeHabit,TResult? Function( String? existingHabitId,  String? premadeHabitIdToUpdate)?  loadHabits,TResult? Function( Uint8List imageData,  String contentType)?  selectBannerImage,TResult? Function( String premadeHabitId)?  uploadBannerImage,}) {final _that = this;
switch (_that) {
case _DeleteHabitEvent() when deleteHabit != null:
return deleteHabit(_that.habit);case _ResetHabitEvent() when resetHabit != null:
return resetHabit(_that.habit);case _UnlinkPremadeHabitEvent() when unlinkPremadeHabit != null:
return unlinkPremadeHabit(_that.habit);case _LoadHabitsEvent() when loadHabits != null:
return loadHabits(_that.existingHabitId,_that.premadeHabitIdToUpdate);case _SelectBannerImageEvent() when selectBannerImage != null:
return selectBannerImage(_that.imageData,_that.contentType);case _UploadBannerImageEvent() when uploadBannerImage != null:
return uploadBannerImage(_that.premadeHabitId);case _:
  return null;

}
}

}

/// @nodoc


class _DeleteHabitEvent implements HabitModificationBlocEvent {
  const _DeleteHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteHabitEventCopyWith<_DeleteHabitEvent> get copyWith => __$DeleteHabitEventCopyWithImpl<_DeleteHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitModificationBlocEvent.deleteHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$DeleteHabitEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$DeleteHabitEventCopyWith(_DeleteHabitEvent value, $Res Function(_DeleteHabitEvent) _then) = __$DeleteHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$DeleteHabitEventCopyWithImpl<$Res>
    implements _$DeleteHabitEventCopyWith<$Res> {
  __$DeleteHabitEventCopyWithImpl(this._self, this._then);

  final _DeleteHabitEvent _self;
  final $Res Function(_DeleteHabitEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_DeleteHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitModificationBlocEvent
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


class _ResetHabitEvent implements HabitModificationBlocEvent {
  const _ResetHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetHabitEventCopyWith<_ResetHabitEvent> get copyWith => __$ResetHabitEventCopyWithImpl<_ResetHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitModificationBlocEvent.resetHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$ResetHabitEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$ResetHabitEventCopyWith(_ResetHabitEvent value, $Res Function(_ResetHabitEvent) _then) = __$ResetHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$ResetHabitEventCopyWithImpl<$Res>
    implements _$ResetHabitEventCopyWith<$Res> {
  __$ResetHabitEventCopyWithImpl(this._self, this._then);

  final _ResetHabitEvent _self;
  final $Res Function(_ResetHabitEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_ResetHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitModificationBlocEvent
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


class _UnlinkPremadeHabitEvent implements HabitModificationBlocEvent {
  const _UnlinkPremadeHabitEvent(this.habit);
  

 final  Habit habit;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlinkPremadeHabitEventCopyWith<_UnlinkPremadeHabitEvent> get copyWith => __$UnlinkPremadeHabitEventCopyWithImpl<_UnlinkPremadeHabitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlinkPremadeHabitEvent&&(identical(other.habit, habit) || other.habit == habit));
}


@override
int get hashCode => Object.hash(runtimeType,habit);

@override
String toString() {
  return 'HabitModificationBlocEvent.unlinkPremadeHabit(habit: $habit)';
}


}

/// @nodoc
abstract mixin class _$UnlinkPremadeHabitEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$UnlinkPremadeHabitEventCopyWith(_UnlinkPremadeHabitEvent value, $Res Function(_UnlinkPremadeHabitEvent) _then) = __$UnlinkPremadeHabitEventCopyWithImpl;
@useResult
$Res call({
 Habit habit
});


$HabitCopyWith<$Res> get habit;

}
/// @nodoc
class __$UnlinkPremadeHabitEventCopyWithImpl<$Res>
    implements _$UnlinkPremadeHabitEventCopyWith<$Res> {
  __$UnlinkPremadeHabitEventCopyWithImpl(this._self, this._then);

  final _UnlinkPremadeHabitEvent _self;
  final $Res Function(_UnlinkPremadeHabitEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? habit = null,}) {
  return _then(_UnlinkPremadeHabitEvent(
null == habit ? _self.habit : habit // ignore: cast_nullable_to_non_nullable
as Habit,
  ));
}

/// Create a copy of HabitModificationBlocEvent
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


class _LoadHabitsEvent implements HabitModificationBlocEvent {
  const _LoadHabitsEvent({this.existingHabitId, this.premadeHabitIdToUpdate});
  

 final  String? existingHabitId;
 final  String? premadeHabitIdToUpdate;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadHabitsEventCopyWith<_LoadHabitsEvent> get copyWith => __$LoadHabitsEventCopyWithImpl<_LoadHabitsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadHabitsEvent&&(identical(other.existingHabitId, existingHabitId) || other.existingHabitId == existingHabitId)&&(identical(other.premadeHabitIdToUpdate, premadeHabitIdToUpdate) || other.premadeHabitIdToUpdate == premadeHabitIdToUpdate));
}


@override
int get hashCode => Object.hash(runtimeType,existingHabitId,premadeHabitIdToUpdate);

@override
String toString() {
  return 'HabitModificationBlocEvent.loadHabits(existingHabitId: $existingHabitId, premadeHabitIdToUpdate: $premadeHabitIdToUpdate)';
}


}

/// @nodoc
abstract mixin class _$LoadHabitsEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$LoadHabitsEventCopyWith(_LoadHabitsEvent value, $Res Function(_LoadHabitsEvent) _then) = __$LoadHabitsEventCopyWithImpl;
@useResult
$Res call({
 String? existingHabitId, String? premadeHabitIdToUpdate
});




}
/// @nodoc
class __$LoadHabitsEventCopyWithImpl<$Res>
    implements _$LoadHabitsEventCopyWith<$Res> {
  __$LoadHabitsEventCopyWithImpl(this._self, this._then);

  final _LoadHabitsEvent _self;
  final $Res Function(_LoadHabitsEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? existingHabitId = freezed,Object? premadeHabitIdToUpdate = freezed,}) {
  return _then(_LoadHabitsEvent(
existingHabitId: freezed == existingHabitId ? _self.existingHabitId : existingHabitId // ignore: cast_nullable_to_non_nullable
as String?,premadeHabitIdToUpdate: freezed == premadeHabitIdToUpdate ? _self.premadeHabitIdToUpdate : premadeHabitIdToUpdate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _SelectBannerImageEvent implements HabitModificationBlocEvent {
  const _SelectBannerImageEvent({required this.imageData, required this.contentType});
  

 final  Uint8List imageData;
 final  String contentType;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectBannerImageEventCopyWith<_SelectBannerImageEvent> get copyWith => __$SelectBannerImageEventCopyWithImpl<_SelectBannerImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectBannerImageEvent&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'HabitModificationBlocEvent.selectBannerImage(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$SelectBannerImageEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$SelectBannerImageEventCopyWith(_SelectBannerImageEvent value, $Res Function(_SelectBannerImageEvent) _then) = __$SelectBannerImageEventCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class __$SelectBannerImageEventCopyWithImpl<$Res>
    implements _$SelectBannerImageEventCopyWith<$Res> {
  __$SelectBannerImageEventCopyWithImpl(this._self, this._then);

  final _SelectBannerImageEvent _self;
  final $Res Function(_SelectBannerImageEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_SelectBannerImageEvent(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UploadBannerImageEvent implements HabitModificationBlocEvent {
  const _UploadBannerImageEvent({required this.premadeHabitId});
  

 final  String premadeHabitId;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadBannerImageEventCopyWith<_UploadBannerImageEvent> get copyWith => __$UploadBannerImageEventCopyWithImpl<_UploadBannerImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadBannerImageEvent&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId));
}


@override
int get hashCode => Object.hash(runtimeType,premadeHabitId);

@override
String toString() {
  return 'HabitModificationBlocEvent.uploadBannerImage(premadeHabitId: $premadeHabitId)';
}


}

/// @nodoc
abstract mixin class _$UploadBannerImageEventCopyWith<$Res> implements $HabitModificationBlocEventCopyWith<$Res> {
  factory _$UploadBannerImageEventCopyWith(_UploadBannerImageEvent value, $Res Function(_UploadBannerImageEvent) _then) = __$UploadBannerImageEventCopyWithImpl;
@useResult
$Res call({
 String premadeHabitId
});




}
/// @nodoc
class __$UploadBannerImageEventCopyWithImpl<$Res>
    implements _$UploadBannerImageEventCopyWith<$Res> {
  __$UploadBannerImageEventCopyWithImpl(this._self, this._then);

  final _UploadBannerImageEvent _self;
  final $Res Function(_UploadBannerImageEvent) _then;

/// Create a copy of HabitModificationBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeHabitId = null,}) {
  return _then(_UploadBannerImageEvent(
premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HabitModificationBlocState {

 HabitModificationBlocStatus get blocStatus; Habit? get existingHabit; PremadeHabit? get connectedPremadeHabit; Uint8List? get selectedBannerImageData; String? get selectedBannerImageContentType; bool get isUploadingBanner;
/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitModificationBlocStateCopyWith<HabitModificationBlocState> get copyWith => _$HabitModificationBlocStateCopyWithImpl<HabitModificationBlocState>(this as HabitModificationBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitModificationBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.existingHabit, existingHabit) || other.existingHabit == existingHabit)&&(identical(other.connectedPremadeHabit, connectedPremadeHabit) || other.connectedPremadeHabit == connectedPremadeHabit)&&const DeepCollectionEquality().equals(other.selectedBannerImageData, selectedBannerImageData)&&(identical(other.selectedBannerImageContentType, selectedBannerImageContentType) || other.selectedBannerImageContentType == selectedBannerImageContentType)&&(identical(other.isUploadingBanner, isUploadingBanner) || other.isUploadingBanner == isUploadingBanner));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,existingHabit,connectedPremadeHabit,const DeepCollectionEquality().hash(selectedBannerImageData),selectedBannerImageContentType,isUploadingBanner);

@override
String toString() {
  return 'HabitModificationBlocState(blocStatus: $blocStatus, existingHabit: $existingHabit, connectedPremadeHabit: $connectedPremadeHabit, selectedBannerImageData: $selectedBannerImageData, selectedBannerImageContentType: $selectedBannerImageContentType, isUploadingBanner: $isUploadingBanner)';
}


}

/// @nodoc
abstract mixin class $HabitModificationBlocStateCopyWith<$Res>  {
  factory $HabitModificationBlocStateCopyWith(HabitModificationBlocState value, $Res Function(HabitModificationBlocState) _then) = _$HabitModificationBlocStateCopyWithImpl;
@useResult
$Res call({
 HabitModificationBlocStatus blocStatus, Habit? existingHabit, PremadeHabit? connectedPremadeHabit, Uint8List? selectedBannerImageData, String? selectedBannerImageContentType, bool isUploadingBanner
});


$HabitCopyWith<$Res>? get existingHabit;$PremadeHabitCopyWith<$Res>? get connectedPremadeHabit;

}
/// @nodoc
class _$HabitModificationBlocStateCopyWithImpl<$Res>
    implements $HabitModificationBlocStateCopyWith<$Res> {
  _$HabitModificationBlocStateCopyWithImpl(this._self, this._then);

  final HabitModificationBlocState _self;
  final $Res Function(HabitModificationBlocState) _then;

/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? existingHabit = freezed,Object? connectedPremadeHabit = freezed,Object? selectedBannerImageData = freezed,Object? selectedBannerImageContentType = freezed,Object? isUploadingBanner = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitModificationBlocStatus,existingHabit: freezed == existingHabit ? _self.existingHabit : existingHabit // ignore: cast_nullable_to_non_nullable
as Habit?,connectedPremadeHabit: freezed == connectedPremadeHabit ? _self.connectedPremadeHabit : connectedPremadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabit?,selectedBannerImageData: freezed == selectedBannerImageData ? _self.selectedBannerImageData : selectedBannerImageData // ignore: cast_nullable_to_non_nullable
as Uint8List?,selectedBannerImageContentType: freezed == selectedBannerImageContentType ? _self.selectedBannerImageContentType : selectedBannerImageContentType // ignore: cast_nullable_to_non_nullable
as String?,isUploadingBanner: null == isUploadingBanner ? _self.isUploadingBanner : isUploadingBanner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get existingHabit {
    if (_self.existingHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.existingHabit!, (value) {
    return _then(_self.copyWith(existingHabit: value));
  });
}/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitCopyWith<$Res>? get connectedPremadeHabit {
    if (_self.connectedPremadeHabit == null) {
    return null;
  }

  return $PremadeHabitCopyWith<$Res>(_self.connectedPremadeHabit!, (value) {
    return _then(_self.copyWith(connectedPremadeHabit: value));
  });
}
}


/// Adds pattern-matching-related methods to [HabitModificationBlocState].
extension HabitModificationBlocStatePatterns on HabitModificationBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitModificationBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitModificationBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitModificationBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitModificationBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitModificationBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitModificationBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HabitModificationBlocStatus blocStatus,  Habit? existingHabit,  PremadeHabit? connectedPremadeHabit,  Uint8List? selectedBannerImageData,  String? selectedBannerImageContentType,  bool isUploadingBanner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitModificationBlocState() when $default != null:
return $default(_that.blocStatus,_that.existingHabit,_that.connectedPremadeHabit,_that.selectedBannerImageData,_that.selectedBannerImageContentType,_that.isUploadingBanner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HabitModificationBlocStatus blocStatus,  Habit? existingHabit,  PremadeHabit? connectedPremadeHabit,  Uint8List? selectedBannerImageData,  String? selectedBannerImageContentType,  bool isUploadingBanner)  $default,) {final _that = this;
switch (_that) {
case _HabitModificationBlocState():
return $default(_that.blocStatus,_that.existingHabit,_that.connectedPremadeHabit,_that.selectedBannerImageData,_that.selectedBannerImageContentType,_that.isUploadingBanner);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HabitModificationBlocStatus blocStatus,  Habit? existingHabit,  PremadeHabit? connectedPremadeHabit,  Uint8List? selectedBannerImageData,  String? selectedBannerImageContentType,  bool isUploadingBanner)?  $default,) {final _that = this;
switch (_that) {
case _HabitModificationBlocState() when $default != null:
return $default(_that.blocStatus,_that.existingHabit,_that.connectedPremadeHabit,_that.selectedBannerImageData,_that.selectedBannerImageContentType,_that.isUploadingBanner);case _:
  return null;

}
}

}

/// @nodoc


class _HabitModificationBlocState implements HabitModificationBlocState {
  const _HabitModificationBlocState({this.blocStatus = HabitModificationBlocStatus.initial, this.existingHabit, this.connectedPremadeHabit, this.selectedBannerImageData, this.selectedBannerImageContentType, this.isUploadingBanner = false});
  

@override@JsonKey() final  HabitModificationBlocStatus blocStatus;
@override final  Habit? existingHabit;
@override final  PremadeHabit? connectedPremadeHabit;
@override final  Uint8List? selectedBannerImageData;
@override final  String? selectedBannerImageContentType;
@override@JsonKey() final  bool isUploadingBanner;

/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitModificationBlocStateCopyWith<_HabitModificationBlocState> get copyWith => __$HabitModificationBlocStateCopyWithImpl<_HabitModificationBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitModificationBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.existingHabit, existingHabit) || other.existingHabit == existingHabit)&&(identical(other.connectedPremadeHabit, connectedPremadeHabit) || other.connectedPremadeHabit == connectedPremadeHabit)&&const DeepCollectionEquality().equals(other.selectedBannerImageData, selectedBannerImageData)&&(identical(other.selectedBannerImageContentType, selectedBannerImageContentType) || other.selectedBannerImageContentType == selectedBannerImageContentType)&&(identical(other.isUploadingBanner, isUploadingBanner) || other.isUploadingBanner == isUploadingBanner));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,existingHabit,connectedPremadeHabit,const DeepCollectionEquality().hash(selectedBannerImageData),selectedBannerImageContentType,isUploadingBanner);

@override
String toString() {
  return 'HabitModificationBlocState(blocStatus: $blocStatus, existingHabit: $existingHabit, connectedPremadeHabit: $connectedPremadeHabit, selectedBannerImageData: $selectedBannerImageData, selectedBannerImageContentType: $selectedBannerImageContentType, isUploadingBanner: $isUploadingBanner)';
}


}

/// @nodoc
abstract mixin class _$HabitModificationBlocStateCopyWith<$Res> implements $HabitModificationBlocStateCopyWith<$Res> {
  factory _$HabitModificationBlocStateCopyWith(_HabitModificationBlocState value, $Res Function(_HabitModificationBlocState) _then) = __$HabitModificationBlocStateCopyWithImpl;
@override @useResult
$Res call({
 HabitModificationBlocStatus blocStatus, Habit? existingHabit, PremadeHabit? connectedPremadeHabit, Uint8List? selectedBannerImageData, String? selectedBannerImageContentType, bool isUploadingBanner
});


@override $HabitCopyWith<$Res>? get existingHabit;@override $PremadeHabitCopyWith<$Res>? get connectedPremadeHabit;

}
/// @nodoc
class __$HabitModificationBlocStateCopyWithImpl<$Res>
    implements _$HabitModificationBlocStateCopyWith<$Res> {
  __$HabitModificationBlocStateCopyWithImpl(this._self, this._then);

  final _HabitModificationBlocState _self;
  final $Res Function(_HabitModificationBlocState) _then;

/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? existingHabit = freezed,Object? connectedPremadeHabit = freezed,Object? selectedBannerImageData = freezed,Object? selectedBannerImageContentType = freezed,Object? isUploadingBanner = null,}) {
  return _then(_HabitModificationBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitModificationBlocStatus,existingHabit: freezed == existingHabit ? _self.existingHabit : existingHabit // ignore: cast_nullable_to_non_nullable
as Habit?,connectedPremadeHabit: freezed == connectedPremadeHabit ? _self.connectedPremadeHabit : connectedPremadeHabit // ignore: cast_nullable_to_non_nullable
as PremadeHabit?,selectedBannerImageData: freezed == selectedBannerImageData ? _self.selectedBannerImageData : selectedBannerImageData // ignore: cast_nullable_to_non_nullable
as Uint8List?,selectedBannerImageContentType: freezed == selectedBannerImageContentType ? _self.selectedBannerImageContentType : selectedBannerImageContentType // ignore: cast_nullable_to_non_nullable
as String?,isUploadingBanner: null == isUploadingBanner ? _self.isUploadingBanner : isUploadingBanner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HabitCopyWith<$Res>? get existingHabit {
    if (_self.existingHabit == null) {
    return null;
  }

  return $HabitCopyWith<$Res>(_self.existingHabit!, (value) {
    return _then(_self.copyWith(existingHabit: value));
  });
}/// Create a copy of HabitModificationBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeHabitCopyWith<$Res>? get connectedPremadeHabit {
    if (_self.connectedPremadeHabit == null) {
    return null;
  }

  return $PremadeHabitCopyWith<$Res>(_self.connectedPremadeHabit!, (value) {
    return _then(_self.copyWith(connectedPremadeHabit: value));
  });
}
}

// dart format on
