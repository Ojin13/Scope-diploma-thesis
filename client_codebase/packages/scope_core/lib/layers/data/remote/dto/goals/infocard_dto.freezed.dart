// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'infocard_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InfocardDto {

 String get id; String get name; String get content; bool get isRead; String get timePeriodId; String get goalId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get imagePath; int get sortOrder;
/// Create a copy of InfocardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfocardDtoCopyWith<InfocardDto> get copyWith => _$InfocardDtoCopyWithImpl<InfocardDto>(this as InfocardDto, _$identity);

  /// Serializes this InfocardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfocardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,content,isRead,timePeriodId,goalId,createdAt,updatedAt,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'InfocardDto(id: $id, name: $name, content: $content, isRead: $isRead, timePeriodId: $timePeriodId, goalId: $goalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $InfocardDtoCopyWith<$Res>  {
  factory $InfocardDtoCopyWith(InfocardDto value, $Res Function(InfocardDto) _then) = _$InfocardDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String content, bool isRead, String timePeriodId, String goalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imagePath, int sortOrder
});




}
/// @nodoc
class _$InfocardDtoCopyWithImpl<$Res>
    implements $InfocardDtoCopyWith<$Res> {
  _$InfocardDtoCopyWithImpl(this._self, this._then);

  final InfocardDto _self;
  final $Res Function(InfocardDto) _then;

/// Create a copy of InfocardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? content = null,Object? isRead = null,Object? timePeriodId = null,Object? goalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InfocardDto].
extension InfocardDtoPatterns on InfocardDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfocardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfocardDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfocardDto value)  $default,){
final _that = this;
switch (_that) {
case _InfocardDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfocardDto value)?  $default,){
final _that = this;
switch (_that) {
case _InfocardDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String content,  bool isRead,  String timePeriodId,  String goalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfocardDto() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriodId,_that.goalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String content,  bool isRead,  String timePeriodId,  String goalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)  $default,) {final _that = this;
switch (_that) {
case _InfocardDto():
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriodId,_that.goalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String content,  bool isRead,  String timePeriodId,  String goalId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imagePath,  int sortOrder)?  $default,) {final _that = this;
switch (_that) {
case _InfocardDto() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriodId,_that.goalId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imagePath,_that.sortOrder);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InfocardDto implements InfocardDto {
  const _InfocardDto({required this.id, required this.name, required this.content, required this.isRead, required this.timePeriodId, required this.goalId, required this.createdAt, required this.updatedAt, required this.isDeleted, this.imagePath, this.sortOrder = 0});
  factory _InfocardDto.fromJson(Map<String, dynamic> json) => _$InfocardDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String content;
@override final  bool isRead;
@override final  String timePeriodId;
@override final  String goalId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? imagePath;
@override@JsonKey() final  int sortOrder;

/// Create a copy of InfocardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfocardDtoCopyWith<_InfocardDto> get copyWith => __$InfocardDtoCopyWithImpl<_InfocardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InfocardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfocardDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,content,isRead,timePeriodId,goalId,createdAt,updatedAt,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'InfocardDto(id: $id, name: $name, content: $content, isRead: $isRead, timePeriodId: $timePeriodId, goalId: $goalId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class _$InfocardDtoCopyWith<$Res> implements $InfocardDtoCopyWith<$Res> {
  factory _$InfocardDtoCopyWith(_InfocardDto value, $Res Function(_InfocardDto) _then) = __$InfocardDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String content, bool isRead, String timePeriodId, String goalId, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imagePath, int sortOrder
});




}
/// @nodoc
class __$InfocardDtoCopyWithImpl<$Res>
    implements _$InfocardDtoCopyWith<$Res> {
  __$InfocardDtoCopyWithImpl(this._self, this._then);

  final _InfocardDto _self;
  final $Res Function(_InfocardDto) _then;

/// Create a copy of InfocardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? content = null,Object? isRead = null,Object? timePeriodId = null,Object? goalId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,}) {
  return _then(_InfocardDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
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
