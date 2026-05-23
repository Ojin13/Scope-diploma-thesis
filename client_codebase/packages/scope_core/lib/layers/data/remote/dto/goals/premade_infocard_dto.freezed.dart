// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_infocard_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeInfocardDto {

 String get id; String get name; String get content; String get premadeGoalId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get imagePath; int get sortOrder;
/// Create a copy of PremadeInfocardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeInfocardDtoCopyWith<PremadeInfocardDto> get copyWith => _$PremadeInfocardDtoCopyWithImpl<PremadeInfocardDto>(this as PremadeInfocardDto, _$identity);

  /// Serializes this PremadeInfocardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeInfocardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,content,premadeGoalId,createdAt,updatedAt,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'PremadeInfocardDto(id: $id, name: $name, content: $content, premadeGoalId: $premadeGoalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $PremadeInfocardDtoCopyWith<$Res>  {
  factory $PremadeInfocardDtoCopyWith(PremadeInfocardDto value, $Res Function(PremadeInfocardDto) _then) = _$PremadeInfocardDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String content, String premadeGoalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imagePath, int sortOrder
});




}
/// @nodoc
class _$PremadeInfocardDtoCopyWithImpl<$Res>
    implements $PremadeInfocardDtoCopyWith<$Res> {
  _$PremadeInfocardDtoCopyWithImpl(this._self, this._then);

  final PremadeInfocardDto _self;
  final $Res Function(PremadeInfocardDto) _then;

/// Create a copy of PremadeInfocardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? content = null,Object? premadeGoalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeInfocardDto].
extension PremadeInfocardDtoPatterns on PremadeInfocardDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeInfocardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeInfocardDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeInfocardDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeInfocardDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeInfocardDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeInfocardDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String content,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeInfocardDto() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String content,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _PremadeInfocardDto():
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String content,  String premadeGoalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _PremadeInfocardDto() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeInfocardDto implements PremadeInfocardDto {
  const _PremadeInfocardDto({required this.id, required this.name, required this.content, required this.premadeGoalId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.imagePath, this.sortOrder = 0});
  factory _PremadeInfocardDto.fromJson(Map<String, dynamic> json) => _$PremadeInfocardDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String content;
@override final  String premadeGoalId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? imagePath;
@override@JsonKey() final  int sortOrder;

/// Create a copy of PremadeInfocardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeInfocardDtoCopyWith<_PremadeInfocardDto> get copyWith => __$PremadeInfocardDtoCopyWithImpl<_PremadeInfocardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeInfocardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeInfocardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,content,premadeGoalId,createdAt,updatedAt,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'PremadeInfocardDto(id: $id, name: $name, content: $content, premadeGoalId: $premadeGoalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$PremadeInfocardDtoCopyWith<$Res> implements $PremadeInfocardDtoCopyWith<$Res> {
  factory _$PremadeInfocardDtoCopyWith(_PremadeInfocardDto value, $Res Function(_PremadeInfocardDto) _then) = __$PremadeInfocardDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String content, String premadeGoalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imagePath, int sortOrder
});




}
/// @nodoc
class __$PremadeInfocardDtoCopyWithImpl<$Res>
    implements _$PremadeInfocardDtoCopyWith<$Res> {
  __$PremadeInfocardDtoCopyWithImpl(this._self, this._then);

  final _PremadeInfocardDto _self;
  final $Res Function(_PremadeInfocardDto) _then;

/// Create a copy of PremadeInfocardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? content = null,Object? premadeGoalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,}) {
  return _then(_PremadeInfocardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
