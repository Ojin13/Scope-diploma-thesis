// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dungeon_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DungeonDetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DungeonDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DungeonDetailEvent()';
}


}

/// @nodoc
class $DungeonDetailEventCopyWith<$Res>  {
$DungeonDetailEventCopyWith(DungeonDetailEvent _, $Res Function(DungeonDetailEvent) __);
}


/// Adds pattern-matching-related methods to [DungeonDetailEvent].
extension DungeonDetailEventPatterns on DungeonDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initialize value)?  initialize,TResult Function( _LoadPremadeHabitNames value)?  loadPremadeHabitNames,TResult Function( _LoadRecommendedLevel value)?  loadRecommendedLevel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initialize() when initialize != null:
return initialize(_that);case _LoadPremadeHabitNames() when loadPremadeHabitNames != null:
return loadPremadeHabitNames(_that);case _LoadRecommendedLevel() when loadRecommendedLevel != null:
return loadRecommendedLevel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initialize value)  initialize,required TResult Function( _LoadPremadeHabitNames value)  loadPremadeHabitNames,required TResult Function( _LoadRecommendedLevel value)  loadRecommendedLevel,}){
final _that = this;
switch (_that) {
case _Initialize():
return initialize(_that);case _LoadPremadeHabitNames():
return loadPremadeHabitNames(_that);case _LoadRecommendedLevel():
return loadRecommendedLevel(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initialize value)?  initialize,TResult? Function( _LoadPremadeHabitNames value)?  loadPremadeHabitNames,TResult? Function( _LoadRecommendedLevel value)?  loadRecommendedLevel,}){
final _that = this;
switch (_that) {
case _Initialize() when initialize != null:
return initialize(_that);case _LoadPremadeHabitNames() when loadPremadeHabitNames != null:
return loadPremadeHabitNames(_that);case _LoadRecommendedLevel() when loadRecommendedLevel != null:
return loadRecommendedLevel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String dungeonId,  String goalId)?  initialize,TResult Function( List<String> premadeHabitIds)?  loadPremadeHabitNames,TResult Function( String dungeonId)?  loadRecommendedLevel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initialize() when initialize != null:
return initialize(_that.dungeonId,_that.goalId);case _LoadPremadeHabitNames() when loadPremadeHabitNames != null:
return loadPremadeHabitNames(_that.premadeHabitIds);case _LoadRecommendedLevel() when loadRecommendedLevel != null:
return loadRecommendedLevel(_that.dungeonId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String dungeonId,  String goalId)  initialize,required TResult Function( List<String> premadeHabitIds)  loadPremadeHabitNames,required TResult Function( String dungeonId)  loadRecommendedLevel,}) {final _that = this;
switch (_that) {
case _Initialize():
return initialize(_that.dungeonId,_that.goalId);case _LoadPremadeHabitNames():
return loadPremadeHabitNames(_that.premadeHabitIds);case _LoadRecommendedLevel():
return loadRecommendedLevel(_that.dungeonId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String dungeonId,  String goalId)?  initialize,TResult? Function( List<String> premadeHabitIds)?  loadPremadeHabitNames,TResult? Function( String dungeonId)?  loadRecommendedLevel,}) {final _that = this;
switch (_that) {
case _Initialize() when initialize != null:
return initialize(_that.dungeonId,_that.goalId);case _LoadPremadeHabitNames() when loadPremadeHabitNames != null:
return loadPremadeHabitNames(_that.premadeHabitIds);case _LoadRecommendedLevel() when loadRecommendedLevel != null:
return loadRecommendedLevel(_that.dungeonId);case _:
  return null;

}
}

}

/// @nodoc


class _Initialize implements DungeonDetailEvent {
  const _Initialize({required this.dungeonId, required this.goalId});
  

 final  String dungeonId;
 final  String goalId;

/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitializeCopyWith<_Initialize> get copyWith => __$InitializeCopyWithImpl<_Initialize>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initialize&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId)&&(identical(other.goalId, goalId) || other.goalId == goalId));
}


@override
int get hashCode => Object.hash(runtimeType,dungeonId,goalId);

@override
String toString() {
  return 'DungeonDetailEvent.initialize(dungeonId: $dungeonId, goalId: $goalId)';
}


}

/// @nodoc
abstract mixin class _$InitializeCopyWith<$Res> implements $DungeonDetailEventCopyWith<$Res> {
  factory _$InitializeCopyWith(_Initialize value, $Res Function(_Initialize) _then) = __$InitializeCopyWithImpl;
@useResult
$Res call({
 String dungeonId, String goalId
});




}
/// @nodoc
class __$InitializeCopyWithImpl<$Res>
    implements _$InitializeCopyWith<$Res> {
  __$InitializeCopyWithImpl(this._self, this._then);

  final _Initialize _self;
  final $Res Function(_Initialize) _then;

/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dungeonId = null,Object? goalId = null,}) {
  return _then(_Initialize(
dungeonId: null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoadPremadeHabitNames implements DungeonDetailEvent {
  const _LoadPremadeHabitNames(final  List<String> premadeHabitIds): _premadeHabitIds = premadeHabitIds;
  

 final  List<String> _premadeHabitIds;
 List<String> get premadeHabitIds {
  if (_premadeHabitIds is EqualUnmodifiableListView) return _premadeHabitIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_premadeHabitIds);
}


/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadPremadeHabitNamesCopyWith<_LoadPremadeHabitNames> get copyWith => __$LoadPremadeHabitNamesCopyWithImpl<_LoadPremadeHabitNames>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPremadeHabitNames&&const DeepCollectionEquality().equals(other._premadeHabitIds, _premadeHabitIds));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_premadeHabitIds));

@override
String toString() {
  return 'DungeonDetailEvent.loadPremadeHabitNames(premadeHabitIds: $premadeHabitIds)';
}


}

/// @nodoc
abstract mixin class _$LoadPremadeHabitNamesCopyWith<$Res> implements $DungeonDetailEventCopyWith<$Res> {
  factory _$LoadPremadeHabitNamesCopyWith(_LoadPremadeHabitNames value, $Res Function(_LoadPremadeHabitNames) _then) = __$LoadPremadeHabitNamesCopyWithImpl;
@useResult
$Res call({
 List<String> premadeHabitIds
});




}
/// @nodoc
class __$LoadPremadeHabitNamesCopyWithImpl<$Res>
    implements _$LoadPremadeHabitNamesCopyWith<$Res> {
  __$LoadPremadeHabitNamesCopyWithImpl(this._self, this._then);

  final _LoadPremadeHabitNames _self;
  final $Res Function(_LoadPremadeHabitNames) _then;

/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeHabitIds = null,}) {
  return _then(_LoadPremadeHabitNames(
null == premadeHabitIds ? _self._premadeHabitIds : premadeHabitIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _LoadRecommendedLevel implements DungeonDetailEvent {
  const _LoadRecommendedLevel(this.dungeonId);
  

 final  String dungeonId;

/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadRecommendedLevelCopyWith<_LoadRecommendedLevel> get copyWith => __$LoadRecommendedLevelCopyWithImpl<_LoadRecommendedLevel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadRecommendedLevel&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId));
}


@override
int get hashCode => Object.hash(runtimeType,dungeonId);

@override
String toString() {
  return 'DungeonDetailEvent.loadRecommendedLevel(dungeonId: $dungeonId)';
}


}

/// @nodoc
abstract mixin class _$LoadRecommendedLevelCopyWith<$Res> implements $DungeonDetailEventCopyWith<$Res> {
  factory _$LoadRecommendedLevelCopyWith(_LoadRecommendedLevel value, $Res Function(_LoadRecommendedLevel) _then) = __$LoadRecommendedLevelCopyWithImpl;
@useResult
$Res call({
 String dungeonId
});




}
/// @nodoc
class __$LoadRecommendedLevelCopyWithImpl<$Res>
    implements _$LoadRecommendedLevelCopyWith<$Res> {
  __$LoadRecommendedLevelCopyWithImpl(this._self, this._then);

  final _LoadRecommendedLevel _self;
  final $Res Function(_LoadRecommendedLevel) _then;

/// Create a copy of DungeonDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dungeonId = null,}) {
  return _then(_LoadRecommendedLevel(
null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DungeonDetailState {

 DungeonDetailStatus get status; String get dungeonName; String get dungeonDescription; List<String> get requiredPremadeHabitIds; Map<String, PremadeHabit> get premadeHabits; int? get recommendedLevel; bool get isDungeonWon; int get numberOfAttempts;
/// Create a copy of DungeonDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DungeonDetailStateCopyWith<DungeonDetailState> get copyWith => _$DungeonDetailStateCopyWithImpl<DungeonDetailState>(this as DungeonDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DungeonDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.dungeonName, dungeonName) || other.dungeonName == dungeonName)&&(identical(other.dungeonDescription, dungeonDescription) || other.dungeonDescription == dungeonDescription)&&const DeepCollectionEquality().equals(other.requiredPremadeHabitIds, requiredPremadeHabitIds)&&const DeepCollectionEquality().equals(other.premadeHabits, premadeHabits)&&(identical(other.recommendedLevel, recommendedLevel) || other.recommendedLevel == recommendedLevel)&&(identical(other.isDungeonWon, isDungeonWon) || other.isDungeonWon == isDungeonWon)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts));
}


@override
int get hashCode => Object.hash(runtimeType,status,dungeonName,dungeonDescription,const DeepCollectionEquality().hash(requiredPremadeHabitIds),const DeepCollectionEquality().hash(premadeHabits),recommendedLevel,isDungeonWon,numberOfAttempts);

@override
String toString() {
  return 'DungeonDetailState(status: $status, dungeonName: $dungeonName, dungeonDescription: $dungeonDescription, requiredPremadeHabitIds: $requiredPremadeHabitIds, premadeHabits: $premadeHabits, recommendedLevel: $recommendedLevel, isDungeonWon: $isDungeonWon, numberOfAttempts: $numberOfAttempts)';
}


}

/// @nodoc
abstract mixin class $DungeonDetailStateCopyWith<$Res>  {
  factory $DungeonDetailStateCopyWith(DungeonDetailState value, $Res Function(DungeonDetailState) _then) = _$DungeonDetailStateCopyWithImpl;
@useResult
$Res call({
 DungeonDetailStatus status, String dungeonName, String dungeonDescription, List<String> requiredPremadeHabitIds, Map<String, PremadeHabit> premadeHabits, int? recommendedLevel, bool isDungeonWon, int numberOfAttempts
});




}
/// @nodoc
class _$DungeonDetailStateCopyWithImpl<$Res>
    implements $DungeonDetailStateCopyWith<$Res> {
  _$DungeonDetailStateCopyWithImpl(this._self, this._then);

  final DungeonDetailState _self;
  final $Res Function(DungeonDetailState) _then;

/// Create a copy of DungeonDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? dungeonName = null,Object? dungeonDescription = null,Object? requiredPremadeHabitIds = null,Object? premadeHabits = null,Object? recommendedLevel = freezed,Object? isDungeonWon = null,Object? numberOfAttempts = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DungeonDetailStatus,dungeonName: null == dungeonName ? _self.dungeonName : dungeonName // ignore: cast_nullable_to_non_nullable
as String,dungeonDescription: null == dungeonDescription ? _self.dungeonDescription : dungeonDescription // ignore: cast_nullable_to_non_nullable
as String,requiredPremadeHabitIds: null == requiredPremadeHabitIds ? _self.requiredPremadeHabitIds : requiredPremadeHabitIds // ignore: cast_nullable_to_non_nullable
as List<String>,premadeHabits: null == premadeHabits ? _self.premadeHabits : premadeHabits // ignore: cast_nullable_to_non_nullable
as Map<String, PremadeHabit>,recommendedLevel: freezed == recommendedLevel ? _self.recommendedLevel : recommendedLevel // ignore: cast_nullable_to_non_nullable
as int?,isDungeonWon: null == isDungeonWon ? _self.isDungeonWon : isDungeonWon // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DungeonDetailState].
extension DungeonDetailStatePatterns on DungeonDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DungeonDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DungeonDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DungeonDetailState value)  $default,){
final _that = this;
switch (_that) {
case _DungeonDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DungeonDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _DungeonDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DungeonDetailStatus status,  String dungeonName,  String dungeonDescription,  List<String> requiredPremadeHabitIds,  Map<String, PremadeHabit> premadeHabits,  int? recommendedLevel,  bool isDungeonWon,  int numberOfAttempts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DungeonDetailState() when $default != null:
return $default(_that.status,_that.dungeonName,_that.dungeonDescription,_that.requiredPremadeHabitIds,_that.premadeHabits,_that.recommendedLevel,_that.isDungeonWon,_that.numberOfAttempts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DungeonDetailStatus status,  String dungeonName,  String dungeonDescription,  List<String> requiredPremadeHabitIds,  Map<String, PremadeHabit> premadeHabits,  int? recommendedLevel,  bool isDungeonWon,  int numberOfAttempts)  $default,) {final _that = this;
switch (_that) {
case _DungeonDetailState():
return $default(_that.status,_that.dungeonName,_that.dungeonDescription,_that.requiredPremadeHabitIds,_that.premadeHabits,_that.recommendedLevel,_that.isDungeonWon,_that.numberOfAttempts);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DungeonDetailStatus status,  String dungeonName,  String dungeonDescription,  List<String> requiredPremadeHabitIds,  Map<String, PremadeHabit> premadeHabits,  int? recommendedLevel,  bool isDungeonWon,  int numberOfAttempts)?  $default,) {final _that = this;
switch (_that) {
case _DungeonDetailState() when $default != null:
return $default(_that.status,_that.dungeonName,_that.dungeonDescription,_that.requiredPremadeHabitIds,_that.premadeHabits,_that.recommendedLevel,_that.isDungeonWon,_that.numberOfAttempts);case _:
  return null;

}
}

}

/// @nodoc


class _DungeonDetailState extends DungeonDetailState {
  const _DungeonDetailState({this.status = DungeonDetailStatus.loading, this.dungeonName = '', this.dungeonDescription = '', final  List<String> requiredPremadeHabitIds = const [], final  Map<String, PremadeHabit> premadeHabits = const {}, this.recommendedLevel, this.isDungeonWon = false, this.numberOfAttempts = 0}): _requiredPremadeHabitIds = requiredPremadeHabitIds,_premadeHabits = premadeHabits,super._();
  

@override@JsonKey() final  DungeonDetailStatus status;
@override@JsonKey() final  String dungeonName;
@override@JsonKey() final  String dungeonDescription;
 final  List<String> _requiredPremadeHabitIds;
@override@JsonKey() List<String> get requiredPremadeHabitIds {
  if (_requiredPremadeHabitIds is EqualUnmodifiableListView) return _requiredPremadeHabitIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiredPremadeHabitIds);
}

 final  Map<String, PremadeHabit> _premadeHabits;
@override@JsonKey() Map<String, PremadeHabit> get premadeHabits {
  if (_premadeHabits is EqualUnmodifiableMapView) return _premadeHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_premadeHabits);
}

@override final  int? recommendedLevel;
@override@JsonKey() final  bool isDungeonWon;
@override@JsonKey() final  int numberOfAttempts;

/// Create a copy of DungeonDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DungeonDetailStateCopyWith<_DungeonDetailState> get copyWith => __$DungeonDetailStateCopyWithImpl<_DungeonDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DungeonDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.dungeonName, dungeonName) || other.dungeonName == dungeonName)&&(identical(other.dungeonDescription, dungeonDescription) || other.dungeonDescription == dungeonDescription)&&const DeepCollectionEquality().equals(other._requiredPremadeHabitIds, _requiredPremadeHabitIds)&&const DeepCollectionEquality().equals(other._premadeHabits, _premadeHabits)&&(identical(other.recommendedLevel, recommendedLevel) || other.recommendedLevel == recommendedLevel)&&(identical(other.isDungeonWon, isDungeonWon) || other.isDungeonWon == isDungeonWon)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts));
}


@override
int get hashCode => Object.hash(runtimeType,status,dungeonName,dungeonDescription,const DeepCollectionEquality().hash(_requiredPremadeHabitIds),const DeepCollectionEquality().hash(_premadeHabits),recommendedLevel,isDungeonWon,numberOfAttempts);

@override
String toString() {
  return 'DungeonDetailState(status: $status, dungeonName: $dungeonName, dungeonDescription: $dungeonDescription, requiredPremadeHabitIds: $requiredPremadeHabitIds, premadeHabits: $premadeHabits, recommendedLevel: $recommendedLevel, isDungeonWon: $isDungeonWon, numberOfAttempts: $numberOfAttempts)';
}


}

/// @nodoc
abstract mixin class _$DungeonDetailStateCopyWith<$Res> implements $DungeonDetailStateCopyWith<$Res> {
  factory _$DungeonDetailStateCopyWith(_DungeonDetailState value, $Res Function(_DungeonDetailState) _then) = __$DungeonDetailStateCopyWithImpl;
@override @useResult
$Res call({
 DungeonDetailStatus status, String dungeonName, String dungeonDescription, List<String> requiredPremadeHabitIds, Map<String, PremadeHabit> premadeHabits, int? recommendedLevel, bool isDungeonWon, int numberOfAttempts
});




}
/// @nodoc
class __$DungeonDetailStateCopyWithImpl<$Res>
    implements _$DungeonDetailStateCopyWith<$Res> {
  __$DungeonDetailStateCopyWithImpl(this._self, this._then);

  final _DungeonDetailState _self;
  final $Res Function(_DungeonDetailState) _then;

/// Create a copy of DungeonDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? dungeonName = null,Object? dungeonDescription = null,Object? requiredPremadeHabitIds = null,Object? premadeHabits = null,Object? recommendedLevel = freezed,Object? isDungeonWon = null,Object? numberOfAttempts = null,}) {
  return _then(_DungeonDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DungeonDetailStatus,dungeonName: null == dungeonName ? _self.dungeonName : dungeonName // ignore: cast_nullable_to_non_nullable
as String,dungeonDescription: null == dungeonDescription ? _self.dungeonDescription : dungeonDescription // ignore: cast_nullable_to_non_nullable
as String,requiredPremadeHabitIds: null == requiredPremadeHabitIds ? _self._requiredPremadeHabitIds : requiredPremadeHabitIds // ignore: cast_nullable_to_non_nullable
as List<String>,premadeHabits: null == premadeHabits ? _self._premadeHabits : premadeHabits // ignore: cast_nullable_to_non_nullable
as Map<String, PremadeHabit>,recommendedLevel: freezed == recommendedLevel ? _self.recommendedLevel : recommendedLevel // ignore: cast_nullable_to_non_nullable
as int?,isDungeonWon: null == isDungeonWon ? _self.isDungeonWon : isDungeonWon // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
