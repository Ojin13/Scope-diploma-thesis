// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_habit_connection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeGoalHabitConnection {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get premadeGoalId; String get premadeHabitId; bool get isDeleted;
/// Create a copy of PremadeGoalHabitConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalHabitConnectionCopyWith<PremadeGoalHabitConnection> get copyWith => _$PremadeGoalHabitConnectionCopyWithImpl<PremadeGoalHabitConnection>(this as PremadeGoalHabitConnection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalHabitConnection&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,premadeGoalId,premadeHabitId,isDeleted);

@override
String toString() {
  return 'PremadeGoalHabitConnection(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, premadeGoalId: $premadeGoalId, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalHabitConnectionCopyWith<$Res>  {
  factory $PremadeGoalHabitConnectionCopyWith(PremadeGoalHabitConnection value, $Res Function(PremadeGoalHabitConnection) _then) = _$PremadeGoalHabitConnectionCopyWithImpl;
@useResult
$Res call({
 String id, String premadeGoalId, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeGoalHabitConnectionCopyWithImpl<$Res>
    implements $PremadeGoalHabitConnectionCopyWith<$Res> {
  _$PremadeGoalHabitConnectionCopyWithImpl(this._self, this._then);

  final PremadeGoalHabitConnection _self;
  final $Res Function(PremadeGoalHabitConnection) _then;

/// Create a copy of PremadeGoalHabitConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeGoalId = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalHabitConnection].
extension PremadeGoalHabitConnectionPatterns on PremadeGoalHabitConnection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalHabitConnection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalHabitConnection value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalHabitConnection value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeGoalId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection():
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeGoalId,  String premadeHabitId,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalHabitConnection() when $default != null:
return $default(_that.id,_that.premadeGoalId,_that.premadeHabitId,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeGoalHabitConnection extends PremadeGoalHabitConnection {
   _PremadeGoalHabitConnection({required this.id, required this.premadeGoalId, required this.premadeHabitId, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String premadeGoalId;
@override final  String premadeHabitId;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of PremadeGoalHabitConnection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalHabitConnectionCopyWith<_PremadeGoalHabitConnection> get copyWith => __$PremadeGoalHabitConnectionCopyWithImpl<_PremadeGoalHabitConnection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalHabitConnection&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.premadeHabitId, premadeHabitId) || other.premadeHabitId == premadeHabitId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,premadeGoalId,premadeHabitId,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeGoalHabitConnection(id: $id, premadeGoalId: $premadeGoalId, premadeHabitId: $premadeHabitId, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalHabitConnectionCopyWith<$Res> implements $PremadeGoalHabitConnectionCopyWith<$Res> {
  factory _$PremadeGoalHabitConnectionCopyWith(_PremadeGoalHabitConnection value, $Res Function(_PremadeGoalHabitConnection) _then) = __$PremadeGoalHabitConnectionCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeGoalId, String premadeHabitId, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeGoalHabitConnectionCopyWithImpl<$Res>
    implements _$PremadeGoalHabitConnectionCopyWith<$Res> {
  __$PremadeGoalHabitConnectionCopyWithImpl(this._self, this._then);

  final _PremadeGoalHabitConnection _self;
  final $Res Function(_PremadeGoalHabitConnection) _then;

/// Create a copy of PremadeGoalHabitConnection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeGoalId = null,Object? premadeHabitId = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeGoalHabitConnection(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,premadeHabitId: null == premadeHabitId ? _self.premadeHabitId : premadeHabitId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
