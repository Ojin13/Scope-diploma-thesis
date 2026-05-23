// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WishlistItemDto {

 String get id; String get name; int get silverPrice; WishlistItemStatus get status; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; String? get imageFilename; String? get description; DateTime? get purchasedAt;
/// Create a copy of WishlistItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistItemDtoCopyWith<WishlistItemDto> get copyWith => _$WishlistItemDtoCopyWithImpl<WishlistItemDto>(this as WishlistItemDto, _$identity);

  /// Serializes this WishlistItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.silverPrice, silverPrice) || other.silverPrice == silverPrice)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageFilename, imageFilename) || other.imageFilename == imageFilename)&&(identical(other.description, description) || other.description == description)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,silverPrice,status,createdAt,updatedAt,isDeleted,imageFilename,description,purchasedAt);

@override
String toString() {
  return 'WishlistItemDto(id: $id, name: $name, silverPrice: $silverPrice, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imageFilename: $imageFilename, description: $description, purchasedAt: $purchasedAt)';
}


}

/// @nodoc
abstract mixin class $WishlistItemDtoCopyWith<$Res>  {
  factory $WishlistItemDtoCopyWith(WishlistItemDto value, $Res Function(WishlistItemDto) _then) = _$WishlistItemDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int silverPrice, WishlistItemStatus status, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imageFilename, String? description, DateTime? purchasedAt
});




}
/// @nodoc
class _$WishlistItemDtoCopyWithImpl<$Res>
    implements $WishlistItemDtoCopyWith<$Res> {
  _$WishlistItemDtoCopyWithImpl(this._self, this._then);

  final WishlistItemDto _self;
  final $Res Function(WishlistItemDto) _then;

/// Create a copy of WishlistItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? silverPrice = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imageFilename = freezed,Object? description = freezed,Object? purchasedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,silverPrice: null == silverPrice ? _self.silverPrice : silverPrice // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistItemStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageFilename: freezed == imageFilename ? _self.imageFilename : imageFilename // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,purchasedAt: freezed == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistItemDto].
extension WishlistItemDtoPatterns on WishlistItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistItemDto value)  $default,){
final _that = this;
switch (_that) {
case _WishlistItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int silverPrice,  WishlistItemStatus status,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageFilename,  String? description,  DateTime? purchasedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistItemDto() when $default != null:
return $default(_that.id,_that.name,_that.silverPrice,_that.status,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageFilename,_that.description,_that.purchasedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int silverPrice,  WishlistItemStatus status,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageFilename,  String? description,  DateTime? purchasedAt)  $default,) {final _that = this;
switch (_that) {
case _WishlistItemDto():
return $default(_that.id,_that.name,_that.silverPrice,_that.status,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageFilename,_that.description,_that.purchasedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int silverPrice,  WishlistItemStatus status,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  String? imageFilename,  String? description,  DateTime? purchasedAt)?  $default,) {final _that = this;
switch (_that) {
case _WishlistItemDto() when $default != null:
return $default(_that.id,_that.name,_that.silverPrice,_that.status,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.imageFilename,_that.description,_that.purchasedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WishlistItemDto implements WishlistItemDto {
  const _WishlistItemDto({required this.id, required this.name, required this.silverPrice, required this.status, required this.createdAt, required this.updatedAt, required this.isDeleted, this.imageFilename, this.description, this.purchasedAt});
  factory _WishlistItemDto.fromJson(Map<String, dynamic> json) => _$WishlistItemDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int silverPrice;
@override final  WishlistItemStatus status;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  String? imageFilename;
@override final  String? description;
@override final  DateTime? purchasedAt;

/// Create a copy of WishlistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistItemDtoCopyWith<_WishlistItemDto> get copyWith => __$WishlistItemDtoCopyWithImpl<_WishlistItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishlistItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.silverPrice, silverPrice) || other.silverPrice == silverPrice)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imageFilename, imageFilename) || other.imageFilename == imageFilename)&&(identical(other.description, description) || other.description == description)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,silverPrice,status,createdAt,updatedAt,isDeleted,imageFilename,description,purchasedAt);

@override
String toString() {
  return 'WishlistItemDto(id: $id, name: $name, silverPrice: $silverPrice, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, imageFilename: $imageFilename, description: $description, purchasedAt: $purchasedAt)';
}


}

/// @nodoc
abstract mixin class _$WishlistItemDtoCopyWith<$Res> implements $WishlistItemDtoCopyWith<$Res> {
  factory _$WishlistItemDtoCopyWith(_WishlistItemDto value, $Res Function(_WishlistItemDto) _then) = __$WishlistItemDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int silverPrice, WishlistItemStatus status, DateTime createdAt, DateTime updatedAt, bool isDeleted, String? imageFilename, String? description, DateTime? purchasedAt
});




}
/// @nodoc
class __$WishlistItemDtoCopyWithImpl<$Res>
    implements _$WishlistItemDtoCopyWith<$Res> {
  __$WishlistItemDtoCopyWithImpl(this._self, this._then);

  final _WishlistItemDto _self;
  final $Res Function(_WishlistItemDto) _then;

/// Create a copy of WishlistItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? silverPrice = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? imageFilename = freezed,Object? description = freezed,Object? purchasedAt = freezed,}) {
  return _then(_WishlistItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,silverPrice: null == silverPrice ? _self.silverPrice : silverPrice // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WishlistItemStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imageFilename: freezed == imageFilename ? _self.imageFilename : imageFilename // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,purchasedAt: freezed == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
