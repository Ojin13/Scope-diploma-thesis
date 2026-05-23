// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeDungeon {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; bool get isDeleted; int get backgroundImageIndex; List<String> get requiredPremadeHabitIds;
/// Create a copy of PremadeDungeon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonCopyWith<PremadeDungeon> get copyWith => _$PremadeDungeonCopyWithImpl<PremadeDungeon>(this as PremadeDungeon, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeon&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.backgroundImageIndex, backgroundImageIndex) || other.backgroundImageIndex == backgroundImageIndex)&&const DeepCollectionEquality().equals(other.requiredPremadeHabitIds, requiredPremadeHabitIds));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,description,isDeleted,backgroundImageIndex,const DeepCollectionEquality().hash(requiredPremadeHabitIds));

@override
String toString() {
  return 'PremadeDungeon(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, isDeleted: $isDeleted, backgroundImageIndex: $backgroundImageIndex, requiredPremadeHabitIds: $requiredPremadeHabitIds)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonCopyWith<$Res>  {
  factory $PremadeDungeonCopyWith(PremadeDungeon value, $Res Function(PremadeDungeon) _then) = _$PremadeDungeonCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, bool isDeleted, int backgroundImageIndex, List<String> requiredPremadeHabitIds, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeDungeonCopyWithImpl<$Res>
    implements $PremadeDungeonCopyWith<$Res> {
  _$PremadeDungeonCopyWithImpl(this._self, this._then);

  final PremadeDungeon _self;
  final $Res Function(PremadeDungeon) _then;

/// Create a copy of PremadeDungeon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isDeleted = null,Object? backgroundImageIndex = null,Object? requiredPremadeHabitIds = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,backgroundImageIndex: null == backgroundImageIndex ? _self.backgroundImageIndex : backgroundImageIndex // ignore: cast_nullable_to_non_nullable
as int,requiredPremadeHabitIds: null == requiredPremadeHabitIds ? _self.requiredPremadeHabitIds : requiredPremadeHabitIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeon].
extension PremadeDungeonPatterns on PremadeDungeon {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeon() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeon value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeon():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeon value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeon() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isDeleted,  int backgroundImageIndex,  List<String> requiredPremadeHabitIds,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeon() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isDeleted,_that.backgroundImageIndex,_that.requiredPremadeHabitIds,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  bool isDeleted,  int backgroundImageIndex,  List<String> requiredPremadeHabitIds,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeon():
return $default(_that.id,_that.name,_that.description,_that.isDeleted,_that.backgroundImageIndex,_that.requiredPremadeHabitIds,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  bool isDeleted,  int backgroundImageIndex,  List<String> requiredPremadeHabitIds,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeon() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isDeleted,_that.backgroundImageIndex,_that.requiredPremadeHabitIds,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeDungeon extends PremadeDungeon {
   _PremadeDungeon({required this.id, required this.name, required this.description, required this.isDeleted, this.backgroundImageIndex = 0, final  List<String> requiredPremadeHabitIds = const [], final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _requiredPremadeHabitIds = requiredPremadeHabitIds,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  bool isDeleted;
@override@JsonKey() final  int backgroundImageIndex;
 final  List<String> _requiredPremadeHabitIds;
@override@JsonKey() List<String> get requiredPremadeHabitIds {
  if (_requiredPremadeHabitIds is EqualUnmodifiableListView) return _requiredPremadeHabitIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiredPremadeHabitIds);
}


/// Create a copy of PremadeDungeon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonCopyWith<_PremadeDungeon> get copyWith => __$PremadeDungeonCopyWithImpl<_PremadeDungeon>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeon&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.backgroundImageIndex, backgroundImageIndex) || other.backgroundImageIndex == backgroundImageIndex)&&const DeepCollectionEquality().equals(other._requiredPremadeHabitIds, _requiredPremadeHabitIds)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,isDeleted,backgroundImageIndex,const DeepCollectionEquality().hash(_requiredPremadeHabitIds),createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeDungeon(id: $id, name: $name, description: $description, isDeleted: $isDeleted, backgroundImageIndex: $backgroundImageIndex, requiredPremadeHabitIds: $requiredPremadeHabitIds, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonCopyWith<$Res> implements $PremadeDungeonCopyWith<$Res> {
  factory _$PremadeDungeonCopyWith(_PremadeDungeon value, $Res Function(_PremadeDungeon) _then) = __$PremadeDungeonCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, bool isDeleted, int backgroundImageIndex, List<String> requiredPremadeHabitIds, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeDungeonCopyWithImpl<$Res>
    implements _$PremadeDungeonCopyWith<$Res> {
  __$PremadeDungeonCopyWithImpl(this._self, this._then);

  final _PremadeDungeon _self;
  final $Res Function(_PremadeDungeon) _then;

/// Create a copy of PremadeDungeon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? isDeleted = null,Object? backgroundImageIndex = null,Object? requiredPremadeHabitIds = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeDungeon(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,backgroundImageIndex: null == backgroundImageIndex ? _self.backgroundImageIndex : backgroundImageIndex // ignore: cast_nullable_to_non_nullable
as int,requiredPremadeHabitIds: null == requiredPremadeHabitIds ? _self._requiredPremadeHabitIds : requiredPremadeHabitIds // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
