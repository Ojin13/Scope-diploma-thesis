// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoalDto {

 String get id; String get name; String get description; String get timePeriodId; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; bool get isCompleted; DateTime get started; GoalCategoryType? get categoryType; DateTime? get deadline; String? get parentGoalId; String? get premadeGoalId; String? get imagePath; String? get motivation; String? get desiredOutcome; bool get weeklyRetrospectionEnabled; bool get monthlyRetrospectionEnabled; int? get reflectionReminderMinuteOfDay; bool get allowUnorderedCompletion; bool get isContainer; bool get isRootParent; int get sortOrder; String? get premadeDungeonId;
/// Create a copy of GoalDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalDtoCopyWith<GoalDto> get copyWith => _$GoalDtoCopyWithImpl<GoalDto>(this as GoalDto, _$identity);

  /// Serializes this GoalDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.started, started) || other.started == started)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.parentGoalId, parentGoalId) || other.parentGoalId == parentGoalId)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.isRootParent, isRootParent) || other.isRootParent == isRootParent)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,timePeriodId,createdAt,updatedAt,isDeleted,isCompleted,started,categoryType,deadline,parentGoalId,premadeGoalId,imagePath,motivation,desiredOutcome,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,allowUnorderedCompletion,isContainer,isRootParent,sortOrder,premadeDungeonId]);

@override
String toString() {
  return 'GoalDto(id: $id, name: $name, description: $description, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isCompleted: $isCompleted, started: $started, categoryType: $categoryType, deadline: $deadline, parentGoalId: $parentGoalId, premadeGoalId: $premadeGoalId, imagePath: $imagePath, motivation: $motivation, desiredOutcome: $desiredOutcome, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, allowUnorderedCompletion: $allowUnorderedCompletion, isContainer: $isContainer, isRootParent: $isRootParent, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId)';
}


}

/// @nodoc
abstract mixin class $GoalDtoCopyWith<$Res>  {
  factory $GoalDtoCopyWith(GoalDto value, $Res Function(GoalDto) _then) = _$GoalDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isCompleted, DateTime started, GoalCategoryType? categoryType, DateTime? deadline, String? parentGoalId, String? premadeGoalId, String? imagePath, String? motivation, String? desiredOutcome, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int? reflectionReminderMinuteOfDay, bool allowUnorderedCompletion, bool isContainer, bool isRootParent, int sortOrder, String? premadeDungeonId
});




}
/// @nodoc
class _$GoalDtoCopyWithImpl<$Res>
    implements $GoalDtoCopyWith<$Res> {
  _$GoalDtoCopyWithImpl(this._self, this._then);

  final GoalDto _self;
  final $Res Function(GoalDto) _then;

/// Create a copy of GoalDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isCompleted = null,Object? started = null,Object? categoryType = freezed,Object? deadline = freezed,Object? parentGoalId = freezed,Object? premadeGoalId = freezed,Object? imagePath = freezed,Object? motivation = freezed,Object? desiredOutcome = freezed,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = freezed,Object? allowUnorderedCompletion = null,Object? isContainer = null,Object? isRootParent = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,started: null == started ? _self.started : started // ignore: cast_nullable_to_non_nullable
as DateTime,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,parentGoalId: freezed == parentGoalId ? _self.parentGoalId : parentGoalId // ignore: cast_nullable_to_non_nullable
as String?,premadeGoalId: freezed == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,motivation: freezed == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String?,desiredOutcome: freezed == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String?,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: freezed == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,isRootParent: null == isRootParent ? _self.isRootParent : isRootParent // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoalDto].
extension GoalDtoPatterns on GoalDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoalDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoalDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoalDto value)  $default,){
final _that = this;
switch (_that) {
case _GoalDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoalDto value)?  $default,){
final _that = this;
switch (_that) {
case _GoalDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isCompleted,  DateTime started,  GoalCategoryType? categoryType,  DateTime? deadline,  String? parentGoalId,  String? premadeGoalId,  String? imagePath,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  bool allowUnorderedCompletion,  bool isContainer,  bool isRootParent,  int sortOrder,  String? premadeDungeonId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoalDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isCompleted,_that.started,_that.categoryType,_that.deadline,_that.parentGoalId,_that.premadeGoalId,_that.imagePath,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.allowUnorderedCompletion,_that.isContainer,_that.isRootParent,_that.sortOrder,_that.premadeDungeonId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isCompleted,  DateTime started,  GoalCategoryType? categoryType,  DateTime? deadline,  String? parentGoalId,  String? premadeGoalId,  String? imagePath,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  bool allowUnorderedCompletion,  bool isContainer,  bool isRootParent,  int sortOrder,  String? premadeDungeonId)  $default,) {final _that = this;
switch (_that) {
case _GoalDto():
return $default(_that.id,_that.name,_that.description,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isCompleted,_that.started,_that.categoryType,_that.deadline,_that.parentGoalId,_that.premadeGoalId,_that.imagePath,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.allowUnorderedCompletion,_that.isContainer,_that.isRootParent,_that.sortOrder,_that.premadeDungeonId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String timePeriodId,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  bool isCompleted,  DateTime started,  GoalCategoryType? categoryType,  DateTime? deadline,  String? parentGoalId,  String? premadeGoalId,  String? imagePath,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  bool allowUnorderedCompletion,  bool isContainer,  bool isRootParent,  int sortOrder,  String? premadeDungeonId)?  $default,) {final _that = this;
switch (_that) {
case _GoalDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.timePeriodId,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.isCompleted,_that.started,_that.categoryType,_that.deadline,_that.parentGoalId,_that.premadeGoalId,_that.imagePath,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.allowUnorderedCompletion,_that.isContainer,_that.isRootParent,_that.sortOrder,_that.premadeDungeonId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GoalDto implements GoalDto {
  const _GoalDto({required this.id, required this.name, required this.description, required this.timePeriodId, required this.createdAt, required this.updatedAt, required this.isDeleted, required this.isCompleted, required this.started, this.categoryType, this.deadline, this.parentGoalId, this.premadeGoalId, this.imagePath, this.motivation, this.desiredOutcome, this.weeklyRetrospectionEnabled = false, this.monthlyRetrospectionEnabled = false, this.reflectionReminderMinuteOfDay, this.allowUnorderedCompletion = false, this.isContainer = false, this.isRootParent = false, this.sortOrder = 0, this.premadeDungeonId});
  factory _GoalDto.fromJson(Map<String, dynamic> json) => _$GoalDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  String timePeriodId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override final  bool isCompleted;
@override final  DateTime started;
@override final  GoalCategoryType? categoryType;
@override final  DateTime? deadline;
@override final  String? parentGoalId;
@override final  String? premadeGoalId;
@override final  String? imagePath;
@override final  String? motivation;
@override final  String? desiredOutcome;
@override@JsonKey() final  bool weeklyRetrospectionEnabled;
@override@JsonKey() final  bool monthlyRetrospectionEnabled;
@override final  int? reflectionReminderMinuteOfDay;
@override@JsonKey() final  bool allowUnorderedCompletion;
@override@JsonKey() final  bool isContainer;
@override@JsonKey() final  bool isRootParent;
@override@JsonKey() final  int sortOrder;
@override final  String? premadeDungeonId;

/// Create a copy of GoalDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalDtoCopyWith<_GoalDto> get copyWith => __$GoalDtoCopyWithImpl<_GoalDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GoalDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoalDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.timePeriodId, timePeriodId) || other.timePeriodId == timePeriodId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.started, started) || other.started == started)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.parentGoalId, parentGoalId) || other.parentGoalId == parentGoalId)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.isRootParent, isRootParent) || other.isRootParent == isRootParent)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,timePeriodId,createdAt,updatedAt,isDeleted,isCompleted,started,categoryType,deadline,parentGoalId,premadeGoalId,imagePath,motivation,desiredOutcome,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,allowUnorderedCompletion,isContainer,isRootParent,sortOrder,premadeDungeonId]);

@override
String toString() {
  return 'GoalDto(id: $id, name: $name, description: $description, timePeriodId: $timePeriodId, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, isCompleted: $isCompleted, started: $started, categoryType: $categoryType, deadline: $deadline, parentGoalId: $parentGoalId, premadeGoalId: $premadeGoalId, imagePath: $imagePath, motivation: $motivation, desiredOutcome: $desiredOutcome, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, allowUnorderedCompletion: $allowUnorderedCompletion, isContainer: $isContainer, isRootParent: $isRootParent, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId)';
}


}

/// @nodoc
abstract mixin class _$GoalDtoCopyWith<$Res> implements $GoalDtoCopyWith<$Res> {
  factory _$GoalDtoCopyWith(_GoalDto value, $Res Function(_GoalDto) _then) = __$GoalDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String timePeriodId, DateTime createdAt, DateTime updatedAt, bool isDeleted, bool isCompleted, DateTime started, GoalCategoryType? categoryType, DateTime? deadline, String? parentGoalId, String? premadeGoalId, String? imagePath, String? motivation, String? desiredOutcome, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int? reflectionReminderMinuteOfDay, bool allowUnorderedCompletion, bool isContainer, bool isRootParent, int sortOrder, String? premadeDungeonId
});




}
/// @nodoc
class __$GoalDtoCopyWithImpl<$Res>
    implements _$GoalDtoCopyWith<$Res> {
  __$GoalDtoCopyWithImpl(this._self, this._then);

  final _GoalDto _self;
  final $Res Function(_GoalDto) _then;

/// Create a copy of GoalDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? timePeriodId = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? isCompleted = null,Object? started = null,Object? categoryType = freezed,Object? deadline = freezed,Object? parentGoalId = freezed,Object? premadeGoalId = freezed,Object? imagePath = freezed,Object? motivation = freezed,Object? desiredOutcome = freezed,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = freezed,Object? allowUnorderedCompletion = null,Object? isContainer = null,Object? isRootParent = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,}) {
  return _then(_GoalDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timePeriodId: null == timePeriodId ? _self.timePeriodId : timePeriodId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,started: null == started ? _self.started : started // ignore: cast_nullable_to_non_nullable
as DateTime,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,parentGoalId: freezed == parentGoalId ? _self.parentGoalId : parentGoalId // ignore: cast_nullable_to_non_nullable
as String?,premadeGoalId: freezed == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,motivation: freezed == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String?,desiredOutcome: freezed == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String?,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: freezed == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,isRootParent: null == isRootParent ? _self.isRootParent : isRootParent // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
