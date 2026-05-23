// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeGoalDto {

 String get id; String get name; String get description; int get difficulty; GoalCategoryType get categoryType; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; TimePeriodType get timePeriodType; bool get allowUnorderedCompletion; int get numberOfUsers; String? get bannerFilename; String? get imagePath; String? get parentPremadeGoalId; bool get isContainer; int get timePeriodOffset; int get sortOrder; String? get premadeDungeonId;
/// Create a copy of PremadeGoalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalDtoCopyWith<PremadeGoalDto> get copyWith => _$PremadeGoalDtoCopyWithImpl<PremadeGoalDto>(this as PremadeGoalDto, _$identity);

  /// Serializes this PremadeGoalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.bannerFilename, bannerFilename) || other.bannerFilename == bannerFilename)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentPremadeGoalId, parentPremadeGoalId) || other.parentPremadeGoalId == parentPremadeGoalId)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.timePeriodOffset, timePeriodOffset) || other.timePeriodOffset == timePeriodOffset)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,difficulty,categoryType,createdAt,updatedAt,isDeleted,timePeriodType,allowUnorderedCompletion,numberOfUsers,bannerFilename,imagePath,parentPremadeGoalId,isContainer,timePeriodOffset,sortOrder,premadeDungeonId);

@override
String toString() {
  return 'PremadeGoalDto(id: $id, name: $name, description: $description, difficulty: $difficulty, categoryType: $categoryType, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, timePeriodType: $timePeriodType, allowUnorderedCompletion: $allowUnorderedCompletion, numberOfUsers: $numberOfUsers, bannerFilename: $bannerFilename, imagePath: $imagePath, parentPremadeGoalId: $parentPremadeGoalId, isContainer: $isContainer, timePeriodOffset: $timePeriodOffset, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalDtoCopyWith<$Res>  {
  factory $PremadeGoalDtoCopyWith(PremadeGoalDto value, $Res Function(PremadeGoalDto) _then) = _$PremadeGoalDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int difficulty, GoalCategoryType categoryType, DateTime createdAt, DateTime updatedAt, bool isDeleted, TimePeriodType timePeriodType, bool allowUnorderedCompletion, int numberOfUsers, String? bannerFilename, String? imagePath, String? parentPremadeGoalId, bool isContainer, int timePeriodOffset, int sortOrder, String? premadeDungeonId
});




}
/// @nodoc
class _$PremadeGoalDtoCopyWithImpl<$Res>
    implements $PremadeGoalDtoCopyWith<$Res> {
  _$PremadeGoalDtoCopyWithImpl(this._self, this._then);

  final PremadeGoalDto _self;
  final $Res Function(PremadeGoalDto) _then;

/// Create a copy of PremadeGoalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? difficulty = null,Object? categoryType = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? timePeriodType = null,Object? allowUnorderedCompletion = null,Object? numberOfUsers = null,Object? bannerFilename = freezed,Object? imagePath = freezed,Object? parentPremadeGoalId = freezed,Object? isContainer = null,Object? timePeriodOffset = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,bannerFilename: freezed == bannerFilename ? _self.bannerFilename : bannerFilename // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentPremadeGoalId: freezed == parentPremadeGoalId ? _self.parentPremadeGoalId : parentPremadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,timePeriodOffset: null == timePeriodOffset ? _self.timePeriodOffset : timePeriodOffset // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalDto].
extension PremadeGoalDtoPatterns on PremadeGoalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int difficulty,  GoalCategoryType categoryType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TimePeriodType timePeriodType,  bool allowUnorderedCompletion,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  String? parentPremadeGoalId,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.categoryType,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.timePeriodType,_that.allowUnorderedCompletion,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoalId,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int difficulty,  GoalCategoryType categoryType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TimePeriodType timePeriodType,  bool allowUnorderedCompletion,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  String? parentPremadeGoalId,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalDto():
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.categoryType,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.timePeriodType,_that.allowUnorderedCompletion,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoalId,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int difficulty,  GoalCategoryType categoryType,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  TimePeriodType timePeriodType,  bool allowUnorderedCompletion,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  String? parentPremadeGoalId,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.categoryType,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.timePeriodType,_that.allowUnorderedCompletion,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoalId,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeGoalDto implements PremadeGoalDto {
  const _PremadeGoalDto({required this.id, required this.name, required this.description, required this.difficulty, required this.categoryType, required this.createdAt, required this.updatedAt, required this.isDeleted, this.timePeriodType = TimePeriodType.month, this.allowUnorderedCompletion = false, this.numberOfUsers = 0, this.bannerFilename, this.imagePath, this.parentPremadeGoalId, this.isContainer = false, this.timePeriodOffset = 0, this.sortOrder = 0, this.premadeDungeonId});
  factory _PremadeGoalDto.fromJson(Map<String, dynamic> json) => _$PremadeGoalDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  int difficulty;
@override final  GoalCategoryType categoryType;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  TimePeriodType timePeriodType;
@override@JsonKey() final  bool allowUnorderedCompletion;
@override@JsonKey() final  int numberOfUsers;
@override final  String? bannerFilename;
@override final  String? imagePath;
@override final  String? parentPremadeGoalId;
@override@JsonKey() final  bool isContainer;
@override@JsonKey() final  int timePeriodOffset;
@override@JsonKey() final  int sortOrder;
@override final  String? premadeDungeonId;

/// Create a copy of PremadeGoalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalDtoCopyWith<_PremadeGoalDto> get copyWith => __$PremadeGoalDtoCopyWithImpl<_PremadeGoalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeGoalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.bannerFilename, bannerFilename) || other.bannerFilename == bannerFilename)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentPremadeGoalId, parentPremadeGoalId) || other.parentPremadeGoalId == parentPremadeGoalId)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.timePeriodOffset, timePeriodOffset) || other.timePeriodOffset == timePeriodOffset)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,difficulty,categoryType,createdAt,updatedAt,isDeleted,timePeriodType,allowUnorderedCompletion,numberOfUsers,bannerFilename,imagePath,parentPremadeGoalId,isContainer,timePeriodOffset,sortOrder,premadeDungeonId);

@override
String toString() {
  return 'PremadeGoalDto(id: $id, name: $name, description: $description, difficulty: $difficulty, categoryType: $categoryType, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, timePeriodType: $timePeriodType, allowUnorderedCompletion: $allowUnorderedCompletion, numberOfUsers: $numberOfUsers, bannerFilename: $bannerFilename, imagePath: $imagePath, parentPremadeGoalId: $parentPremadeGoalId, isContainer: $isContainer, timePeriodOffset: $timePeriodOffset, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalDtoCopyWith<$Res> implements $PremadeGoalDtoCopyWith<$Res> {
  factory _$PremadeGoalDtoCopyWith(_PremadeGoalDto value, $Res Function(_PremadeGoalDto) _then) = __$PremadeGoalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int difficulty, GoalCategoryType categoryType, DateTime createdAt, DateTime updatedAt, bool isDeleted, TimePeriodType timePeriodType, bool allowUnorderedCompletion, int numberOfUsers, String? bannerFilename, String? imagePath, String? parentPremadeGoalId, bool isContainer, int timePeriodOffset, int sortOrder, String? premadeDungeonId
});




}
/// @nodoc
class __$PremadeGoalDtoCopyWithImpl<$Res>
    implements _$PremadeGoalDtoCopyWith<$Res> {
  __$PremadeGoalDtoCopyWithImpl(this._self, this._then);

  final _PremadeGoalDto _self;
  final $Res Function(_PremadeGoalDto) _then;

/// Create a copy of PremadeGoalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? difficulty = null,Object? categoryType = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? timePeriodType = null,Object? allowUnorderedCompletion = null,Object? numberOfUsers = null,Object? bannerFilename = freezed,Object? imagePath = freezed,Object? parentPremadeGoalId = freezed,Object? isContainer = null,Object? timePeriodOffset = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,}) {
  return _then(_PremadeGoalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,bannerFilename: freezed == bannerFilename ? _self.bannerFilename : bannerFilename // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentPremadeGoalId: freezed == parentPremadeGoalId ? _self.parentPremadeGoalId : parentPremadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,timePeriodOffset: null == timePeriodOffset ? _self.timePeriodOffset : timePeriodOffset // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
