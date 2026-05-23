// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checklist_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChecklistItemDto {

 String get id; ChecklistItemType get itemType; bool get isCompleted; DateTime? get completedAtUtc; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of ChecklistItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChecklistItemDtoCopyWith<ChecklistItemDto> get copyWith => _$ChecklistItemDtoCopyWithImpl<ChecklistItemDto>(this as ChecklistItemDto, _$identity);

  /// Serializes this ChecklistItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedAtUtc, completedAtUtc) || other.completedAtUtc == completedAtUtc)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemType,isCompleted,completedAtUtc,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'ChecklistItemDto(id: $id, itemType: $itemType, isCompleted: $isCompleted, completedAtUtc: $completedAtUtc, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $ChecklistItemDtoCopyWith<$Res>  {
  factory $ChecklistItemDtoCopyWith(ChecklistItemDto value, $Res Function(ChecklistItemDto) _then) = _$ChecklistItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, ChecklistItemType itemType, bool isCompleted, DateTime? completedAtUtc, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$ChecklistItemDtoCopyWithImpl<$Res>
    implements $ChecklistItemDtoCopyWith<$Res> {
  _$ChecklistItemDtoCopyWithImpl(this._self, this._then);

  final ChecklistItemDto _self;
  final $Res Function(ChecklistItemDto) _then;

/// Create a copy of ChecklistItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemType = null,Object? isCompleted = null,Object? completedAtUtc = freezed,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ChecklistItemType,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAtUtc: freezed == completedAtUtc ? _self.completedAtUtc : completedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChecklistItemDto].
extension ChecklistItemDtoPatterns on ChecklistItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChecklistItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChecklistItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChecklistItemDto value)  $default,){
final _that = this;
switch (_that) {
case _ChecklistItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChecklistItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChecklistItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  ChecklistItemType itemType,  bool isCompleted,  DateTime? completedAtUtc,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChecklistItemDto() when $default != null:
return $default(_that.id,_that.itemType,_that.isCompleted,_that.completedAtUtc,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  ChecklistItemType itemType,  bool isCompleted,  DateTime? completedAtUtc,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _ChecklistItemDto():
return $default(_that.id,_that.itemType,_that.isCompleted,_that.completedAtUtc,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  ChecklistItemType itemType,  bool isCompleted,  DateTime? completedAtUtc,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _ChecklistItemDto() when $default != null:
return $default(_that.id,_that.itemType,_that.isCompleted,_that.completedAtUtc,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChecklistItemDto implements ChecklistItemDto {
  const _ChecklistItemDto({required this.id, required this.itemType, required this.isCompleted, required this.completedAtUtc, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _ChecklistItemDto.fromJson(Map<String, dynamic> json) => _$ChecklistItemDtoFromJson(json);

@override final  String id;
@override final  ChecklistItemType itemType;
@override final  bool isCompleted;
@override final  DateTime? completedAtUtc;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of ChecklistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChecklistItemDtoCopyWith<_ChecklistItemDto> get copyWith => __$ChecklistItemDtoCopyWithImpl<_ChecklistItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChecklistItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChecklistItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.completedAtUtc, completedAtUtc) || other.completedAtUtc == completedAtUtc)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,itemType,isCompleted,completedAtUtc,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'ChecklistItemDto(id: $id, itemType: $itemType, isCompleted: $isCompleted, completedAtUtc: $completedAtUtc, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$ChecklistItemDtoCopyWith<$Res> implements $ChecklistItemDtoCopyWith<$Res> {
  factory _$ChecklistItemDtoCopyWith(_ChecklistItemDto value, $Res Function(_ChecklistItemDto) _then) = __$ChecklistItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, ChecklistItemType itemType, bool isCompleted, DateTime? completedAtUtc, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$ChecklistItemDtoCopyWithImpl<$Res>
    implements _$ChecklistItemDtoCopyWith<$Res> {
  __$ChecklistItemDtoCopyWithImpl(this._self, this._then);

  final _ChecklistItemDto _self;
  final $Res Function(_ChecklistItemDto) _then;

/// Create a copy of ChecklistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemType = null,Object? isCompleted = null,Object? completedAtUtc = freezed,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_ChecklistItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as ChecklistItemType,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,completedAtUtc: freezed == completedAtUtc ? _self.completedAtUtc : completedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
