// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon_required_habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeDungeonRequiredHabit {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get premadeDungeonId; String get premadeHabitId; bool get isDeleted;
/// Create a copy of PremadeDungeonRequiredHabit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonRequiredHabitCopyWith<PremadeDungeonRequiredHabit> get copyWith => _$PremadeDungeonRequiredHabitCopyWithImpl<PremadeDungeonRequiredHabit>(this as PremadeDungeonRequiredHabit, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeonRequiredHabit&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,premadeDungeonId,premadeHabitId,isDeleted);

@override
String toString() {
  return 'PremadeDungeonRequiredHabit(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, premadeDungeonId: $premadeDungeonId, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonRequiredHabitCopyWith<$Res>  {
  factory $PremadeDungeonRequiredHabitCopyWith(PremadeDungeonRequiredHabit value, $Res Function(PremadeDungeonRequiredHabit) _then) = _$PremadeDungeonRequiredHabitCopyWithImpl;
@useResult
$Res call({
 String id, String premadeDungeonId, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeDungeonRequiredHabitCopyWithImpl<$Res>
    implements $PremadeDungeonRequiredHabitCopyWith<$Res> {
  _$PremadeDungeonRequiredHabitCopyWithImpl(this._self, this._then);

  final PremadeDungeonRequiredHabit _self;
  final $Res Function(PremadeDungeonRequiredHabit) _then;

/// Create a copy of PremadeDungeonRequiredHabit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeDungeonId = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonId: null == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeonRequiredHabit].
extension PremadeDungeonRequiredHabitPatterns on PremadeDungeonRequiredHabit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeonRequiredHabit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeonRequiredHabit value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeonRequiredHabit value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeDungeonId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit() when $default != null:
return $default(_that.id,_that.premadeDungeonId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeDungeonId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit():
return $default(_that.id,_that.premadeDungeonId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeDungeonId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonRequiredHabit() when $default != null:
return $default(_that.id,_that.premadeDungeonId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeDungeonRequiredHabit extends PremadeDungeonRequiredHabit {
   _PremadeDungeonRequiredHabit({required this.id, required this.premadeDungeonId, required this.premadeHabitId, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String premadeDungeonId;
@override final  String premadeHabitId;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of PremadeDungeonRequiredHabit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonRequiredHabitCopyWith<_PremadeDungeonRequiredHabit> get copyWith => __$PremadeDungeonRequiredHabitCopyWithImpl<_PremadeDungeonRequiredHabit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeonRequiredHabit&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonId,premadeHabitId,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeDungeonRequiredHabit(id: $id, premadeDungeonId: $premadeDungeonId, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonRequiredHabitCopyWith<$Res> implements $PremadeDungeonRequiredHabitCopyWith<$Res> {
  factory _$PremadeDungeonRequiredHabitCopyWith(_PremadeDungeonRequiredHabit value, $Res Function(_PremadeDungeonRequiredHabit) _then) = __$PremadeDungeonRequiredHabitCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeDungeonId, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeDungeonRequiredHabitCopyWithImpl<$Res>
    implements _$PremadeDungeonRequiredHabitCopyWith<$Res> {
  __$PremadeDungeonRequiredHabitCopyWithImpl(this._self, this._then);

  final _PremadeDungeonRequiredHabit _self;
  final $Res Function(_PremadeDungeonRequiredHabit) _then;

/// Create a copy of PremadeDungeonRequiredHabit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeDungeonId = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeDungeonRequiredHabit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonId: null == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
