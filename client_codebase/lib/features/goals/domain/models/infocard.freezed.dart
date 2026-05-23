// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'infocard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Infocard {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get content; bool get isRead; TimePeriod get timePeriod; String get goalId; bool get isDeleted; String? get imagePath; int get sortOrder;
/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfocardCopyWith<Infocard> get copyWith => _$InfocardCopyWithImpl<Infocard>(this as Infocard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Infocard&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,name,content,isRead,timePeriod,goalId,isDeleted,imagePath,sortOrder);

@override
String toString() {
  return 'Infocard(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, content: $content, isRead: $isRead, timePeriod: $timePeriod, goalId: $goalId, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder)';
}


}

/// @nodoc
abstract mixin class $InfocardCopyWith<$Res>  {
  factory $InfocardCopyWith(Infocard value, $Res Function(Infocard) _then) = _$InfocardCopyWithImpl;
@useResult
$Res call({
 String id, String name, String content, bool isRead, TimePeriod timePeriod, String goalId, bool isDeleted, String? imagePath, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


$TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class _$InfocardCopyWithImpl<$Res>
    implements $InfocardCopyWith<$Res> {
  _$InfocardCopyWithImpl(this._self, this._then);

  final Infocard _self;
  final $Res Function(Infocard) _then;

/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? content = null,Object? isRead = null,Object? timePeriod = null,Object? goalId = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}


/// Adds pattern-matching-related methods to [Infocard].
extension InfocardPatterns on Infocard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Infocard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Infocard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Infocard value)  $default,){
final _that = this;
switch (_that) {
case _Infocard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Infocard value)?  $default,){
final _that = this;
switch (_that) {
case _Infocard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String content,  bool isRead,  TimePeriod timePeriod,  String goalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Infocard() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriod,_that.goalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String content,  bool isRead,  TimePeriod timePeriod,  String goalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _Infocard():
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriod,_that.goalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String content,  bool isRead,  TimePeriod timePeriod,  String goalId,  bool isDeleted,  String? imagePath,  int sortOrder,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _Infocard() when $default != null:
return $default(_that.id,_that.name,_that.content,_that.isRead,_that.timePeriod,_that.goalId,_that.isDeleted,_that.imagePath,_that.sortOrder,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _Infocard extends Infocard {
   _Infocard({required this.id, required this.name, required this.content, required this.isRead, required this.timePeriod, required this.goalId, required this.isDeleted, this.imagePath, this.sortOrder = 0, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String content;
@override final  bool isRead;
@override final  TimePeriod timePeriod;
@override final  String goalId;
@override final  bool isDeleted;
@override final  String? imagePath;
@override@JsonKey() final  int sortOrder;

/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfocardCopyWith<_Infocard> get copyWith => __$InfocardCopyWithImpl<_Infocard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Infocard&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.content, content) || other.content == content)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,content,isRead,timePeriod,goalId,isDeleted,imagePath,sortOrder,createdAt,updatedAtUtc);

@override
String toString() {
  return 'Infocard(id: $id, name: $name, content: $content, isRead: $isRead, timePeriod: $timePeriod, goalId: $goalId, isDeleted: $isDeleted, imagePath: $imagePath, sortOrder: $sortOrder, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$InfocardCopyWith<$Res> implements $InfocardCopyWith<$Res> {
  factory _$InfocardCopyWith(_Infocard value, $Res Function(_Infocard) _then) = __$InfocardCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String content, bool isRead, TimePeriod timePeriod, String goalId, bool isDeleted, String? imagePath, int sortOrder, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $TimePeriodCopyWith<$Res> get timePeriod;

}
/// @nodoc
class __$InfocardCopyWithImpl<$Res>
    implements _$InfocardCopyWith<$Res> {
  __$InfocardCopyWithImpl(this._self, this._then);

  final _Infocard _self;
  final $Res Function(_Infocard) _then;

/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? content = null,Object? isRead = null,Object? timePeriod = null,Object? goalId = null,Object? isDeleted = null,Object? imagePath = freezed,Object? sortOrder = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_Infocard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as String,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Infocard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}
}

// dart format on
