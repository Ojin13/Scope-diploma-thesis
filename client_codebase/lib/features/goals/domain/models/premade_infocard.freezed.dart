// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_infocard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeInfocard {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get content; String get premadeGoalId; bool get isDeleted; String? get imagePath; int get sortOrder;
/// Create a copy of PremadeInfocard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeInfocardCopyWith<PremadeInfocard> get copyWith => _$PremadeInfocardCopyWithImpl<PremadeInfocard>(this as PremadeInfocard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeInfocard&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,content,premadeGoalId,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'PremadeInfocard(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, content: $content, premadeGoalId: $premadeGoalId, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $PremadeInfocardCopyWith<$Res>  {
  factory $PremadeInfocardCopyWith(PremadeInfocard value, $Res Function(PremadeInfocard) _then) = _$PremadeInfocardCopyWithImpl;
@useResult
$Res call({
 String id, String name, String content, String premadeGoalId, bool isDeleted, String? imagePath, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeInfocardCopyWithImpl<$Res>
    implements $PremadeInfocardCopyWith<$Res> {
  _$PremadeInfocardCopyWithImpl(this._self, this._then);

  final PremadeInfocard _self;
  final $Res Function(PremadeInfocard) _then;

/// Create a copy of PremadeInfocard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? content = null,Object? premadeGoalId = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeInfocard].
extension PremadeInfocardPatterns on PremadeInfocard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeInfocard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeInfocard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeInfocard value)  $default,){
final _that = this;
switch (_that) {
case _PremadeInfocard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeInfocard value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeInfocard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String content,  String premadeGoalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeInfocard() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String content,  String premadeGoalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeInfocard():
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String content,  String premadeGoalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeInfocard() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.premadeGoalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeInfocard extends PremadeInfocard {
   _PremadeInfocard({required this.id, required this.name, required this.content, required this.premadeGoalId, required this.isDeleted, this.imagePath, this.sortOrder = 0, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String content;
@override final  String premadeGoalId;
@override final  bool isDeleted;
@override final  String? imagePath;
@override@JsonKey() final  int sortOrder;

/// Create a copy of PremadeInfocard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeInfocardCopyWith<_PremadeInfocard> get copyWith => __$PremadeInfocardCopyWithImpl<_PremadeInfocard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeInfocard&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,content,premadeGoalId,isDeleted,imagePath,sortOrder,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeInfocard(id: $id, name: $name, content: $content, premadeGoalId: $premadeGoalId, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeInfocardCopyWith<$Res> implements $PremadeInfocardCopyWith<$Res> {
  factory _$PremadeInfocardCopyWith(_PremadeInfocard value, $Res Function(_PremadeInfocard) _then) = __$PremadeInfocardCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String content, String premadeGoalId, bool isDeleted, String? imagePath, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeInfocardCopyWithImpl<$Res>
    implements _$PremadeInfocardCopyWith<$Res> {
  __$PremadeInfocardCopyWithImpl(this._self, this._then);

  final _PremadeInfocard _self;
  final $Res Function(_PremadeInfocard) _then;

/// Create a copy of PremadeInfocard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? content = null,Object? premadeGoalId = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeInfocard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
