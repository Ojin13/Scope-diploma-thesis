// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_fight_history_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArenaFightHistoryEntry {

 String get fightId; String get opponentId; String get opponentName; bool get isVictory; int get numberOfTurns; DateTime get fightDate; AvatarClass? get opponentAvatarClass; String? get opponentProfilePictureFilename; int get opponentExpAmount;
/// Create a copy of ArenaFightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaFightHistoryEntryCopyWith<ArenaFightHistoryEntry> get copyWith => _$ArenaFightHistoryEntryCopyWithImpl<ArenaFightHistoryEntry>(this as ArenaFightHistoryEntry, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaFightHistoryEntry&&(identical(other.fightId, fightId) || other.fightId == fightId)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.opponentName, opponentName) || other.opponentName == opponentName)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.fightDate, fightDate) || other.fightDate == fightDate)&&(identical(other.opponentAvatarClass, opponentAvatarClass) || other.opponentAvatarClass == opponentAvatarClass)&&(identical(other.opponentProfilePictureFilename, opponentProfilePictureFilename) || other.opponentProfilePictureFilename == opponentProfilePictureFilename)&&(identical(other.opponentExpAmount, opponentExpAmount) || other.opponentExpAmount == opponentExpAmount));
}


@override
int get hashCode => Object.hash(runtimeType,fightId,opponentId,opponentName,isVictory,numberOfTurns,fightDate,opponentAvatarClass,opponentProfilePictureFilename,opponentExpAmount);

@override
String toString() {
  return 'ArenaFightHistoryEntry(fightId: $fightId, opponentId: $opponentId, opponentName: $opponentName, isVictory: $isVictory, numberOfTurns: $numberOfTurns, fightDate: $fightDate, opponentAvatarClass: $opponentAvatarClass, opponentProfilePictureFilename: $opponentProfilePictureFilename, opponentExpAmount: $opponentExpAmount)';
}


}

/// @nodoc
abstract mixin class $ArenaFightHistoryEntryCopyWith<$Res>  {
  factory $ArenaFightHistoryEntryCopyWith(ArenaFightHistoryEntry value, $Res Function(ArenaFightHistoryEntry) _then) = _$ArenaFightHistoryEntryCopyWithImpl;
@useResult
$Res call({
 String fightId, String opponentId, String opponentName, bool isVictory, int numberOfTurns, DateTime fightDate, AvatarClass? opponentAvatarClass, String? opponentProfilePictureFilename, int opponentExpAmount
});




}
/// @nodoc
class _$ArenaFightHistoryEntryCopyWithImpl<$Res>
    implements $ArenaFightHistoryEntryCopyWith<$Res> {
  _$ArenaFightHistoryEntryCopyWithImpl(this._self, this._then);

  final ArenaFightHistoryEntry _self;
  final $Res Function(ArenaFightHistoryEntry) _then;

/// Create a copy of ArenaFightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fightId = null,Object? opponentId = null,Object? opponentName = null,Object? isVictory = null,Object? numberOfTurns = null,Object? fightDate = null,Object? opponentAvatarClass = freezed,Object? opponentProfilePictureFilename = freezed,Object? opponentExpAmount = null,}) {
  return _then(_self.copyWith(
fightId: null == fightId ? _self.fightId : fightId // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,opponentName: null == opponentName ? _self.opponentName : opponentName // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,fightDate: null == fightDate ? _self.fightDate : fightDate // ignore: cast_nullable_to_non_nullable
as DateTime,opponentAvatarClass: freezed == opponentAvatarClass ? _self.opponentAvatarClass : opponentAvatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,opponentProfilePictureFilename: freezed == opponentProfilePictureFilename ? _self.opponentProfilePictureFilename : opponentProfilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,opponentExpAmount: null == opponentExpAmount ? _self.opponentExpAmount : opponentExpAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaFightHistoryEntry].
extension ArenaFightHistoryEntryPatterns on ArenaFightHistoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaFightHistoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaFightHistoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaFightHistoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fightId,  String opponentId,  String opponentName,  bool isVictory,  int numberOfTurns,  DateTime fightDate,  AvatarClass? opponentAvatarClass,  String? opponentProfilePictureFilename,  int opponentExpAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry() when $default != null:
return $default(_that.fightId,_that.opponentId,_that.opponentName,_that.isVictory,_that.numberOfTurns,_that.fightDate,_that.opponentAvatarClass,_that.opponentProfilePictureFilename,_that.opponentExpAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fightId,  String opponentId,  String opponentName,  bool isVictory,  int numberOfTurns,  DateTime fightDate,  AvatarClass? opponentAvatarClass,  String? opponentProfilePictureFilename,  int opponentExpAmount)  $default,) {final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry():
return $default(_that.fightId,_that.opponentId,_that.opponentName,_that.isVictory,_that.numberOfTurns,_that.fightDate,_that.opponentAvatarClass,_that.opponentProfilePictureFilename,_that.opponentExpAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fightId,  String opponentId,  String opponentName,  bool isVictory,  int numberOfTurns,  DateTime fightDate,  AvatarClass? opponentAvatarClass,  String? opponentProfilePictureFilename,  int opponentExpAmount)?  $default,) {final _that = this;
switch (_that) {
case _ArenaFightHistoryEntry() when $default != null:
return $default(_that.fightId,_that.opponentId,_that.opponentName,_that.isVictory,_that.numberOfTurns,_that.fightDate,_that.opponentAvatarClass,_that.opponentProfilePictureFilename,_that.opponentExpAmount);case _:
  return null;

}
}

}

/// @nodoc


class _ArenaFightHistoryEntry implements ArenaFightHistoryEntry {
  const _ArenaFightHistoryEntry({required this.fightId, required this.opponentId, required this.opponentName, required this.isVictory, required this.numberOfTurns, required this.fightDate, this.opponentAvatarClass, this.opponentProfilePictureFilename, this.opponentExpAmount = 0});
  

@override final  String fightId;
@override final  String opponentId;
@override final  String opponentName;
@override final  bool isVictory;
@override final  int numberOfTurns;
@override final  DateTime fightDate;
@override final  AvatarClass? opponentAvatarClass;
@override final  String? opponentProfilePictureFilename;
@override@JsonKey() final  int opponentExpAmount;

/// Create a copy of ArenaFightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaFightHistoryEntryCopyWith<_ArenaFightHistoryEntry> get copyWith => __$ArenaFightHistoryEntryCopyWithImpl<_ArenaFightHistoryEntry>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaFightHistoryEntry&&(identical(other.fightId, fightId) || other.fightId == fightId)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.opponentName, opponentName) || other.opponentName == opponentName)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.fightDate, fightDate) || other.fightDate == fightDate)&&(identical(other.opponentAvatarClass, opponentAvatarClass) || other.opponentAvatarClass == opponentAvatarClass)&&(identical(other.opponentProfilePictureFilename, opponentProfilePictureFilename) || other.opponentProfilePictureFilename == opponentProfilePictureFilename)&&(identical(other.opponentExpAmount, opponentExpAmount) || other.opponentExpAmount == opponentExpAmount));
}


@override
int get hashCode => Object.hash(runtimeType,fightId,opponentId,opponentName,isVictory,numberOfTurns,fightDate,opponentAvatarClass,opponentProfilePictureFilename,opponentExpAmount);

@override
String toString() {
  return 'ArenaFightHistoryEntry(fightId: $fightId, opponentId: $opponentId, opponentName: $opponentName, isVictory: $isVictory, numberOfTurns: $numberOfTurns, fightDate: $fightDate, opponentAvatarClass: $opponentAvatarClass, opponentProfilePictureFilename: $opponentProfilePictureFilename, opponentExpAmount: $opponentExpAmount)';
}


}

/// @nodoc
abstract mixin class _$ArenaFightHistoryEntryCopyWith<$Res> implements $ArenaFightHistoryEntryCopyWith<$Res> {
  factory _$ArenaFightHistoryEntryCopyWith(_ArenaFightHistoryEntry value, $Res Function(_ArenaFightHistoryEntry) _then) = __$ArenaFightHistoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String fightId, String opponentId, String opponentName, bool isVictory, int numberOfTurns, DateTime fightDate, AvatarClass? opponentAvatarClass, String? opponentProfilePictureFilename, int opponentExpAmount
});




}
/// @nodoc
class __$ArenaFightHistoryEntryCopyWithImpl<$Res>
    implements _$ArenaFightHistoryEntryCopyWith<$Res> {
  __$ArenaFightHistoryEntryCopyWithImpl(this._self, this._then);

  final _ArenaFightHistoryEntry _self;
  final $Res Function(_ArenaFightHistoryEntry) _then;

/// Create a copy of ArenaFightHistoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fightId = null,Object? opponentId = null,Object? opponentName = null,Object? isVictory = null,Object? numberOfTurns = null,Object? fightDate = null,Object? opponentAvatarClass = freezed,Object? opponentProfilePictureFilename = freezed,Object? opponentExpAmount = null,}) {
  return _then(_ArenaFightHistoryEntry(
fightId: null == fightId ? _self.fightId : fightId // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,opponentName: null == opponentName ? _self.opponentName : opponentName // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,fightDate: null == fightDate ? _self.fightDate : fightDate // ignore: cast_nullable_to_non_nullable
as DateTime,opponentAvatarClass: freezed == opponentAvatarClass ? _self.opponentAvatarClass : opponentAvatarClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,opponentProfilePictureFilename: freezed == opponentProfilePictureFilename ? _self.opponentProfilePictureFilename : opponentProfilePictureFilename // ignore: cast_nullable_to_non_nullable
as String?,opponentExpAmount: null == opponentExpAmount ? _self.opponentExpAmount : opponentExpAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
