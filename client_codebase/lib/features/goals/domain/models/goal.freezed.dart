// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Goal {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; TimePeriod get timePeriod; bool get isCompleted; bool get isDeleted; DateTime get started; bool get allowUnorderedCompletion; GoalCategoryType? get categoryType; bool get isContainer; bool get isRootParent; String? get motivation; String? get desiredOutcome; bool get weeklyRetrospectionEnabled; bool get monthlyRetrospectionEnabled; int? get reflectionReminderMinuteOfDay; String? get premadeGoalId; DateTime? get deadline; String? get imagePath; Goal? get parentGoal; List<Goal> get subGoals; List<Task> get connectedTasks; List<Infocard> get connectedInfocards; List<Habit> get connectedHabits; List<GoalGuidedJournalStatus> get connectedGuidedJournals; int get sortOrder; String? get premadeDungeonId; String? get dungeonName; bool get dungeonCleared;
/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCopyWith<Goal> get copyWith => _$GoalCopyWithImpl<Goal>(this as Goal, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Goal&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.started, started) || other.started == started)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.isRootParent, isRootParent) || other.isRootParent == isRootParent)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentGoal, parentGoal) || other.parentGoal == parentGoal)&&const DeepCollectionEquality().equals(other.subGoals, subGoals)&&const DeepCollectionEquality().equals(other.connectedTasks, connectedTasks)&&const DeepCollectionEquality().equals(other.connectedInfocards, connectedInfocards)&&const DeepCollectionEquality().equals(other.connectedHabits, connectedHabits)&&const DeepCollectionEquality().equals(other.connectedGuidedJournals, connectedGuidedJournals)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.dungeonName, dungeonName) || other.dungeonName == dungeonName)&&(identical(other.dungeonCleared, dungeonCleared) || other.dungeonCleared == dungeonCleared));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,name,description,timePeriod,isCompleted,isDeleted,started,allowUnorderedCompletion,categoryType,isContainer,isRootParent,motivation,desiredOutcome,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,premadeGoalId,deadline,imagePath,parentGoal,const DeepCollectionEquality().hash(subGoals),const DeepCollectionEquality().hash(connectedTasks),const DeepCollectionEquality().hash(connectedInfocards),const DeepCollectionEquality().hash(connectedHabits),const DeepCollectionEquality().hash(connectedGuidedJournals),sortOrder,premadeDungeonId,dungeonName,dungeonCleared]);

@override
String toString() {
  return 'Goal(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, timePeriod: $timePeriod, isCompleted: $isCompleted, isDeleted: $isDeleted, started: $started, allowUnorderedCompletion: $allowUnorderedCompletion, categoryType: $categoryType, isContainer: $isContainer, isRootParent: $isRootParent, motivation: $motivation, desiredOutcome: $desiredOutcome, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, premadeGoalId: $premadeGoalId, deadline: $deadline, imagePath: $imagePath, parentGoal: $parentGoal, subGoals: $subGoals, connectedTasks: $connectedTasks, connectedInfocards: $connectedInfocards, connectedHabits: $connectedHabits, connectedGuidedJournals: $connectedGuidedJournals, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId, dungeonName: $dungeonName, dungeonCleared: $dungeonCleared)';
}


}

/// @nodoc
abstract mixin class $GoalCopyWith<$Res>  {
  factory $GoalCopyWith(Goal value, $Res Function(Goal) _then) = _$GoalCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, TimePeriod timePeriod, bool isCompleted, bool isDeleted, DateTime started, bool allowUnorderedCompletion, GoalCategoryType? categoryType, bool isContainer, bool isRootParent, String? motivation, String? desiredOutcome, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int? reflectionReminderMinuteOfDay, String? premadeGoalId, DateTime? deadline, String? imagePath, Goal? parentGoal, List<Goal> subGoals, List<Task> connectedTasks, List<Infocard> connectedInfocards, List<Habit> connectedHabits, List<GoalGuidedJournalStatus> connectedGuidedJournals, int sortOrder, String? premadeDungeonId, String? dungeonName, bool dungeonCleared, DateTime? createdAt, DateTime? updatedAtUtc
});


$TimePeriodCopyWith<$Res> get timePeriod;$GoalCopyWith<$Res>? get parentGoal;

}
/// @nodoc
class _$GoalCopyWithImpl<$Res>
    implements $GoalCopyWith<$Res> {
  _$GoalCopyWithImpl(this._self, this._then);

  final Goal _self;
  final $Res Function(Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? timePeriod = null,Object? isCompleted = null,Object? isDeleted = null,Object? started = null,Object? allowUnorderedCompletion = null,Object? categoryType = freezed,Object? isContainer = null,Object? isRootParent = null,Object? motivation = freezed,Object? desiredOutcome = freezed,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = freezed,Object? premadeGoalId = freezed,Object? deadline = freezed,Object? imagePath = freezed,Object? parentGoal = freezed,Object? subGoals = null,Object? connectedTasks = null,Object? connectedInfocards = null,Object? connectedHabits = null,Object? connectedGuidedJournals = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,Object? dungeonName = freezed,Object? dungeonCleared = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,started: null == started ? _self.started : started // ignore: cast_nullable_to_non_nullable
as DateTime,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,isRootParent: null == isRootParent ? _self.isRootParent : isRootParent // ignore: cast_nullable_to_non_nullable
as bool,motivation: freezed == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String?,desiredOutcome: freezed == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String?,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: freezed == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,premadeGoalId: freezed == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentGoal: freezed == parentGoal ? _self.parentGoal : parentGoal // ignore: cast_nullable_to_non_nullable
as Goal?,subGoals: null == subGoals ? _self.subGoals : subGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,connectedTasks: null == connectedTasks ? _self.connectedTasks : connectedTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,connectedInfocards: null == connectedInfocards ? _self.connectedInfocards : connectedInfocards // ignore: cast_nullable_to_non_nullable
as List<Infocard>,connectedHabits: null == connectedHabits ? _self.connectedHabits : connectedHabits // ignore: cast_nullable_to_non_nullable
as List<Habit>,connectedGuidedJournals: null == connectedGuidedJournals ? _self.connectedGuidedJournals : connectedGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<GoalGuidedJournalStatus>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,dungeonName: freezed == dungeonName ? _self.dungeonName : dungeonName // ignore: cast_nullable_to_non_nullable
as String?,dungeonCleared: null == dungeonCleared ? _self.dungeonCleared : dungeonCleared // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get parentGoal {
    if (_self.parentGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.parentGoal!, (value) {
    return _then(_self.copyWith(parentGoal: value));
  });
}
}


/// Adds pattern-matching-related methods to [Goal].
extension GoalPatterns on Goal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Goal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Goal value)  $default,){
final _that = this;
switch (_that) {
case _Goal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Goal value)?  $default,){
final _that = this;
switch (_that) {
case _Goal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  TimePeriod timePeriod,  bool isCompleted,  bool isDeleted,  DateTime started,  bool allowUnorderedCompletion,  GoalCategoryType? categoryType,  bool isContainer,  bool isRootParent,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  String? premadeGoalId,  DateTime? deadline,  String? imagePath,  Goal? parentGoal,  List<Goal> subGoals,  List<Task> connectedTasks,  List<Infocard> connectedInfocards,  List<Habit> connectedHabits,  List<GoalGuidedJournalStatus> connectedGuidedJournals,  int sortOrder,  String? premadeDungeonId,  String? dungeonName,  bool dungeonCleared,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.timePeriod,_that.isCompleted,_that.isDeleted,_that.started,_that.allowUnorderedCompletion,_that.categoryType,_that.isContainer,_that.isRootParent,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.premadeGoalId,_that.deadline,_that.imagePath,_that.parentGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedHabits,_that.connectedGuidedJournals,_that.sortOrder,_that.premadeDungeonId,_that.dungeonName,_that.dungeonCleared,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  TimePeriod timePeriod,  bool isCompleted,  bool isDeleted,  DateTime started,  bool allowUnorderedCompletion,  GoalCategoryType? categoryType,  bool isContainer,  bool isRootParent,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  String? premadeGoalId,  DateTime? deadline,  String? imagePath,  Goal? parentGoal,  List<Goal> subGoals,  List<Task> connectedTasks,  List<Infocard> connectedInfocards,  List<Habit> connectedHabits,  List<GoalGuidedJournalStatus> connectedGuidedJournals,  int sortOrder,  String? premadeDungeonId,  String? dungeonName,  bool dungeonCleared,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _Goal():
return $default(_that.id,_that.name,_that.description,_that.timePeriod,_that.isCompleted,_that.isDeleted,_that.started,_that.allowUnorderedCompletion,_that.categoryType,_that.isContainer,_that.isRootParent,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.premadeGoalId,_that.deadline,_that.imagePath,_that.parentGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedHabits,_that.connectedGuidedJournals,_that.sortOrder,_that.premadeDungeonId,_that.dungeonName,_that.dungeonCleared,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  TimePeriod timePeriod,  bool isCompleted,  bool isDeleted,  DateTime started,  bool allowUnorderedCompletion,  GoalCategoryType? categoryType,  bool isContainer,  bool isRootParent,  String? motivation,  String? desiredOutcome,  bool weeklyRetrospectionEnabled,  bool monthlyRetrospectionEnabled,  int? reflectionReminderMinuteOfDay,  String? premadeGoalId,  DateTime? deadline,  String? imagePath,  Goal? parentGoal,  List<Goal> subGoals,  List<Task> connectedTasks,  List<Infocard> connectedInfocards,  List<Habit> connectedHabits,  List<GoalGuidedJournalStatus> connectedGuidedJournals,  int sortOrder,  String? premadeDungeonId,  String? dungeonName,  bool dungeonCleared,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _Goal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.timePeriod,_that.isCompleted,_that.isDeleted,_that.started,_that.allowUnorderedCompletion,_that.categoryType,_that.isContainer,_that.isRootParent,_that.motivation,_that.desiredOutcome,_that.weeklyRetrospectionEnabled,_that.monthlyRetrospectionEnabled,_that.reflectionReminderMinuteOfDay,_that.premadeGoalId,_that.deadline,_that.imagePath,_that.parentGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedHabits,_that.connectedGuidedJournals,_that.sortOrder,_that.premadeDungeonId,_that.dungeonName,_that.dungeonCleared,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _Goal extends Goal {
   _Goal({required this.id, required this.name, required this.description, required this.timePeriod, required this.isCompleted, required this.isDeleted, required this.started, required this.allowUnorderedCompletion, this.categoryType, this.isContainer = false, this.isRootParent = false, this.motivation, this.desiredOutcome, this.weeklyRetrospectionEnabled = false, this.monthlyRetrospectionEnabled = false, this.reflectionReminderMinuteOfDay, this.premadeGoalId, this.deadline, this.imagePath, this.parentGoal, final  List<Goal> subGoals = const [], final  List<Task> connectedTasks = const [], final  List<Infocard> connectedInfocards = const [], final  List<Habit> connectedHabits = const [], final  List<GoalGuidedJournalStatus> connectedGuidedJournals = const [], this.sortOrder = 0, this.premadeDungeonId, this.dungeonName, this.dungeonCleared = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _subGoals = subGoals,_connectedTasks = connectedTasks,_connectedInfocards = connectedInfocards,_connectedHabits = connectedHabits,_connectedGuidedJournals = connectedGuidedJournals,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  TimePeriod timePeriod;
@override final  bool isCompleted;
@override final  bool isDeleted;
@override final  DateTime started;
@override final  bool allowUnorderedCompletion;
@override final  GoalCategoryType? categoryType;
@override@JsonKey() final  bool isContainer;
@override@JsonKey() final  bool isRootParent;
@override final  String? motivation;
@override final  String? desiredOutcome;
@override@JsonKey() final  bool weeklyRetrospectionEnabled;
@override@JsonKey() final  bool monthlyRetrospectionEnabled;
@override final  int? reflectionReminderMinuteOfDay;
@override final  String? premadeGoalId;
@override final  DateTime? deadline;
@override final  String? imagePath;
@override final  Goal? parentGoal;
 final  List<Goal> _subGoals;
@override@JsonKey() List<Goal> get subGoals {
  if (_subGoals is EqualUnmodifiableListView) return _subGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subGoals);
}

 final  List<Task> _connectedTasks;
@override@JsonKey() List<Task> get connectedTasks {
  if (_connectedTasks is EqualUnmodifiableListView) return _connectedTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedTasks);
}

 final  List<Infocard> _connectedInfocards;
@override@JsonKey() List<Infocard> get connectedInfocards {
  if (_connectedInfocards is EqualUnmodifiableListView) return _connectedInfocards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedInfocards);
}

 final  List<Habit> _connectedHabits;
@override@JsonKey() List<Habit> get connectedHabits {
  if (_connectedHabits is EqualUnmodifiableListView) return _connectedHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedHabits);
}

 final  List<GoalGuidedJournalStatus> _connectedGuidedJournals;
@override@JsonKey() List<GoalGuidedJournalStatus> get connectedGuidedJournals {
  if (_connectedGuidedJournals is EqualUnmodifiableListView) return _connectedGuidedJournals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedGuidedJournals);
}

@override@JsonKey() final  int sortOrder;
@override final  String? premadeDungeonId;
@override final  String? dungeonName;
@override@JsonKey() final  bool dungeonCleared;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoalCopyWith<_Goal> get copyWith => __$GoalCopyWithImpl<_Goal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Goal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.timePeriod, timePeriod) || other.timePeriod == timePeriod)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.started, started) || other.started == started)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.isRootParent, isRootParent) || other.isRootParent == isRootParent)&&(identical(other.motivation, motivation) || other.motivation == motivation)&&(identical(other.desiredOutcome, desiredOutcome) || other.desiredOutcome == desiredOutcome)&&(identical(other.weeklyRetrospectionEnabled, weeklyRetrospectionEnabled) || other.weeklyRetrospectionEnabled == weeklyRetrospectionEnabled)&&(identical(other.monthlyRetrospectionEnabled, monthlyRetrospectionEnabled) || other.monthlyRetrospectionEnabled == monthlyRetrospectionEnabled)&&(identical(other.reflectionReminderMinuteOfDay, reflectionReminderMinuteOfDay) || other.reflectionReminderMinuteOfDay == reflectionReminderMinuteOfDay)&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentGoal, parentGoal) || other.parentGoal == parentGoal)&&const DeepCollectionEquality().equals(other._subGoals, _subGoals)&&const DeepCollectionEquality().equals(other._connectedTasks, _connectedTasks)&&const DeepCollectionEquality().equals(other._connectedInfocards, _connectedInfocards)&&const DeepCollectionEquality().equals(other._connectedHabits, _connectedHabits)&&const DeepCollectionEquality().equals(other._connectedGuidedJournals, _connectedGuidedJournals)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.dungeonName, dungeonName) || other.dungeonName == dungeonName)&&(identical(other.dungeonCleared, dungeonCleared) || other.dungeonCleared == dungeonCleared)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,timePeriod,isCompleted,isDeleted,started,allowUnorderedCompletion,categoryType,isContainer,isRootParent,motivation,desiredOutcome,weeklyRetrospectionEnabled,monthlyRetrospectionEnabled,reflectionReminderMinuteOfDay,premadeGoalId,deadline,imagePath,parentGoal,const DeepCollectionEquality().hash(_subGoals),const DeepCollectionEquality().hash(_connectedTasks),const DeepCollectionEquality().hash(_connectedInfocards),const DeepCollectionEquality().hash(_connectedHabits),const DeepCollectionEquality().hash(_connectedGuidedJournals),sortOrder,premadeDungeonId,dungeonName,dungeonCleared,createdAt,updatedAtUtc]);

@override
String toString() {
  return 'Goal(id: $id, name: $name, description: $description, timePeriod: $timePeriod, isCompleted: $isCompleted, isDeleted: $isDeleted, started: $started, allowUnorderedCompletion: $allowUnorderedCompletion, categoryType: $categoryType, isContainer: $isContainer, isRootParent: $isRootParent, motivation: $motivation, desiredOutcome: $desiredOutcome, weeklyRetrospectionEnabled: $weeklyRetrospectionEnabled, monthlyRetrospectionEnabled: $monthlyRetrospectionEnabled, reflectionReminderMinuteOfDay: $reflectionReminderMinuteOfDay, premadeGoalId: $premadeGoalId, deadline: $deadline, imagePath: $imagePath, parentGoal: $parentGoal, subGoals: $subGoals, connectedTasks: $connectedTasks, connectedInfocards: $connectedInfocards, connectedHabits: $connectedHabits, connectedGuidedJournals: $connectedGuidedJournals, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId, dungeonName: $dungeonName, dungeonCleared: $dungeonCleared, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$GoalCopyWith<$Res> implements $GoalCopyWith<$Res> {
  factory _$GoalCopyWith(_Goal value, $Res Function(_Goal) _then) = __$GoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, TimePeriod timePeriod, bool isCompleted, bool isDeleted, DateTime started, bool allowUnorderedCompletion, GoalCategoryType? categoryType, bool isContainer, bool isRootParent, String? motivation, String? desiredOutcome, bool weeklyRetrospectionEnabled, bool monthlyRetrospectionEnabled, int? reflectionReminderMinuteOfDay, String? premadeGoalId, DateTime? deadline, String? imagePath, Goal? parentGoal, List<Goal> subGoals, List<Task> connectedTasks, List<Infocard> connectedInfocards, List<Habit> connectedHabits, List<GoalGuidedJournalStatus> connectedGuidedJournals, int sortOrder, String? premadeDungeonId, String? dungeonName, bool dungeonCleared, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $TimePeriodCopyWith<$Res> get timePeriod;@override $GoalCopyWith<$Res>? get parentGoal;

}
/// @nodoc
class __$GoalCopyWithImpl<$Res>
    implements _$GoalCopyWith<$Res> {
  __$GoalCopyWithImpl(this._self, this._then);

  final _Goal _self;
  final $Res Function(_Goal) _then;

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? timePeriod = null,Object? isCompleted = null,Object? isDeleted = null,Object? started = null,Object? allowUnorderedCompletion = null,Object? categoryType = freezed,Object? isContainer = null,Object? isRootParent = null,Object? motivation = freezed,Object? desiredOutcome = freezed,Object? weeklyRetrospectionEnabled = null,Object? monthlyRetrospectionEnabled = null,Object? reflectionReminderMinuteOfDay = freezed,Object? premadeGoalId = freezed,Object? deadline = freezed,Object? imagePath = freezed,Object? parentGoal = freezed,Object? subGoals = null,Object? connectedTasks = null,Object? connectedInfocards = null,Object? connectedHabits = null,Object? connectedGuidedJournals = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,Object? dungeonName = freezed,Object? dungeonCleared = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_Goal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timePeriod: null == timePeriod ? _self.timePeriod : timePeriod // ignore: cast_nullable_to_non_nullable
as TimePeriod,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,started: null == started ? _self.started : started // ignore: cast_nullable_to_non_nullable
as DateTime,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,categoryType: freezed == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,isRootParent: null == isRootParent ? _self.isRootParent : isRootParent // ignore: cast_nullable_to_non_nullable
as bool,motivation: freezed == motivation ? _self.motivation : motivation // ignore: cast_nullable_to_non_nullable
as String?,desiredOutcome: freezed == desiredOutcome ? _self.desiredOutcome : desiredOutcome // ignore: cast_nullable_to_non_nullable
as String?,weeklyRetrospectionEnabled: null == weeklyRetrospectionEnabled ? _self.weeklyRetrospectionEnabled : weeklyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthlyRetrospectionEnabled: null == monthlyRetrospectionEnabled ? _self.monthlyRetrospectionEnabled : monthlyRetrospectionEnabled // ignore: cast_nullable_to_non_nullable
as bool,reflectionReminderMinuteOfDay: freezed == reflectionReminderMinuteOfDay ? _self.reflectionReminderMinuteOfDay : reflectionReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int?,premadeGoalId: freezed == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentGoal: freezed == parentGoal ? _self.parentGoal : parentGoal // ignore: cast_nullable_to_non_nullable
as Goal?,subGoals: null == subGoals ? _self._subGoals : subGoals // ignore: cast_nullable_to_non_nullable
as List<Goal>,connectedTasks: null == connectedTasks ? _self._connectedTasks : connectedTasks // ignore: cast_nullable_to_non_nullable
as List<Task>,connectedInfocards: null == connectedInfocards ? _self._connectedInfocards : connectedInfocards // ignore: cast_nullable_to_non_nullable
as List<Infocard>,connectedHabits: null == connectedHabits ? _self._connectedHabits : connectedHabits // ignore: cast_nullable_to_non_nullable
as List<Habit>,connectedGuidedJournals: null == connectedGuidedJournals ? _self._connectedGuidedJournals : connectedGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<GoalGuidedJournalStatus>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,dungeonName: freezed == dungeonName ? _self.dungeonName : dungeonName // ignore: cast_nullable_to_non_nullable
as String?,dungeonCleared: null == dungeonCleared ? _self.dungeonCleared : dungeonCleared // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimePeriodCopyWith<$Res> get timePeriod {
  
  return $TimePeriodCopyWith<$Res>(_self.timePeriod, (value) {
    return _then(_self.copyWith(timePeriod: value));
  });
}/// Create a copy of Goal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get parentGoal {
    if (_self.parentGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.parentGoal!, (value) {
    return _then(_self.copyWith(parentGoal: value));
  });
}
}

// dart format on
