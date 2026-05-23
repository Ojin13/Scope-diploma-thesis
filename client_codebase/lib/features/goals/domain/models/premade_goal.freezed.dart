// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeGoal {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get name; String get description; int get difficulty; TimePeriodType get timePeriodType; GoalCategoryType get categoryType; bool get allowUnorderedCompletion; bool get isDeleted; int get numberOfUsers; String? get bannerFilename; String? get imagePath; PremadeGoal? get parentPremadeGoal; List<PremadeGoal> get subGoals; List<PremadeTask> get connectedTasks; List<PremadeInfocard> get connectedInfocards; List<PremadeGoalGuidedJournal> get connectedGuidedJournals; List<PremadeHabit> get connectedHabits; bool get isContainer; int get timePeriodOffset; int get sortOrder; String? get premadeDungeonId;
/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalCopyWith<PremadeGoal> get copyWith => _$PremadeGoalCopyWithImpl<PremadeGoal>(this as PremadeGoal, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoal&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.bannerFilename, bannerFilename) || other.bannerFilename == bannerFilename)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentPremadeGoal, parentPremadeGoal) || other.parentPremadeGoal == parentPremadeGoal)&&const DeepCollectionEquality().equals(other.subGoals, subGoals)&&const DeepCollectionEquality().equals(other.connectedTasks, connectedTasks)&&const DeepCollectionEquality().equals(other.connectedInfocards, connectedInfocards)&&const DeepCollectionEquality().equals(other.connectedGuidedJournals, connectedGuidedJournals)&&const DeepCollectionEquality().equals(other.connectedHabits, connectedHabits)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.timePeriodOffset, timePeriodOffset) || other.timePeriodOffset == timePeriodOffset)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId));
}


@override
int get hashCode => Object.hashAll([runtimeType,createdAt,updatedAtUtc,id,name,description,difficulty,timePeriodType,categoryType,allowUnorderedCompletion,isDeleted,numberOfUsers,bannerFilename,imagePath,parentPremadeGoal,const DeepCollectionEquality().hash(subGoals),const DeepCollectionEquality().hash(connectedTasks),const DeepCollectionEquality().hash(connectedInfocards),const DeepCollectionEquality().hash(connectedGuidedJournals),const DeepCollectionEquality().hash(connectedHabits),isContainer,timePeriodOffset,sortOrder,premadeDungeonId]);

@override
String toString() {
  return 'PremadeGoal(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, name: $name, description: $description, difficulty: $difficulty, timePeriodType: $timePeriodType, categoryType: $categoryType, allowUnorderedCompletion: $allowUnorderedCompletion, isDeleted: $isDeleted, numberOfUsers: $numberOfUsers, bannerFilename: $bannerFilename, imagePath: $imagePath, parentPremadeGoal: $parentPremadeGoal, subGoals: $subGoals, connectedTasks: $connectedTasks, connectedInfocards: $connectedInfocards, connectedGuidedJournals: $connectedGuidedJournals, connectedHabits: $connectedHabits, isContainer: $isContainer, timePeriodOffset: $timePeriodOffset, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalCopyWith<$Res>  {
  factory $PremadeGoalCopyWith(PremadeGoal value, $Res Function(PremadeGoal) _then) = _$PremadeGoalCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int difficulty, TimePeriodType timePeriodType, GoalCategoryType categoryType, bool allowUnorderedCompletion, bool isDeleted, int numberOfUsers, String? bannerFilename, String? imagePath, PremadeGoal? parentPremadeGoal, List<PremadeGoal> subGoals, List<PremadeTask> connectedTasks, List<PremadeInfocard> connectedInfocards, List<PremadeGoalGuidedJournal> connectedGuidedJournals, List<PremadeHabit> connectedHabits, bool isContainer, int timePeriodOffset, int sortOrder, String? premadeDungeonId, DateTime? createdAt, DateTime? updatedAtUtc
});


$PremadeGoalCopyWith<$Res>? get parentPremadeGoal;

}
/// @nodoc
class _$PremadeGoalCopyWithImpl<$Res>
    implements $PremadeGoalCopyWith<$Res> {
  _$PremadeGoalCopyWithImpl(this._self, this._then);

  final PremadeGoal _self;
  final $Res Function(PremadeGoal) _then;

/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? difficulty = null,Object? timePeriodType = null,Object? categoryType = null,Object? allowUnorderedCompletion = null,Object? isDeleted = null,Object? numberOfUsers = null,Object? bannerFilename = freezed,Object? imagePath = freezed,Object? parentPremadeGoal = freezed,Object? subGoals = null,Object? connectedTasks = null,Object? connectedInfocards = null,Object? connectedGuidedJournals = null,Object? connectedHabits = null,Object? isContainer = null,Object? timePeriodOffset = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,bannerFilename: freezed == bannerFilename ? _self.bannerFilename : bannerFilename // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentPremadeGoal: freezed == parentPremadeGoal ? _self.parentPremadeGoal : parentPremadeGoal // ignore: cast_nullable_to_non_nullable
as PremadeGoal?,subGoals: null == subGoals ? _self.subGoals : subGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,connectedTasks: null == connectedTasks ? _self.connectedTasks : connectedTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTask>,connectedInfocards: null == connectedInfocards ? _self.connectedInfocards : connectedInfocards // ignore: cast_nullable_to_non_nullable
as List<PremadeInfocard>,connectedGuidedJournals: null == connectedGuidedJournals ? _self.connectedGuidedJournals : connectedGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalGuidedJournal>,connectedHabits: null == connectedHabits ? _self.connectedHabits : connectedHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,timePeriodOffset: null == timePeriodOffset ? _self.timePeriodOffset : timePeriodOffset // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeGoalCopyWith<$Res>? get parentPremadeGoal {
    if (_self.parentPremadeGoal == null) {
    return null;
  }

  return $PremadeGoalCopyWith<$Res>(_self.parentPremadeGoal!, (value) {
    return _then(_self.copyWith(parentPremadeGoal: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeGoal].
extension PremadeGoalPatterns on PremadeGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoal value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoal value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int difficulty,  TimePeriodType timePeriodType,  GoalCategoryType categoryType,  bool allowUnorderedCompletion,  bool isDeleted,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  PremadeGoal? parentPremadeGoal,  List<PremadeGoal> subGoals,  List<PremadeTask> connectedTasks,  List<PremadeInfocard> connectedInfocards,  List<PremadeGoalGuidedJournal> connectedGuidedJournals,  List<PremadeHabit> connectedHabits,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.timePeriodType,_that.categoryType,_that.allowUnorderedCompletion,_that.isDeleted,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedGuidedJournals,_that.connectedHabits,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int difficulty,  TimePeriodType timePeriodType,  GoalCategoryType categoryType,  bool allowUnorderedCompletion,  bool isDeleted,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  PremadeGoal? parentPremadeGoal,  List<PremadeGoal> subGoals,  List<PremadeTask> connectedTasks,  List<PremadeInfocard> connectedInfocards,  List<PremadeGoalGuidedJournal> connectedGuidedJournals,  List<PremadeHabit> connectedHabits,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoal():
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.timePeriodType,_that.categoryType,_that.allowUnorderedCompletion,_that.isDeleted,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedGuidedJournals,_that.connectedHabits,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int difficulty,  TimePeriodType timePeriodType,  GoalCategoryType categoryType,  bool allowUnorderedCompletion,  bool isDeleted,  int numberOfUsers,  String? bannerFilename,  String? imagePath,  PremadeGoal? parentPremadeGoal,  List<PremadeGoal> subGoals,  List<PremadeTask> connectedTasks,  List<PremadeInfocard> connectedInfocards,  List<PremadeGoalGuidedJournal> connectedGuidedJournals,  List<PremadeHabit> connectedHabits,  bool isContainer,  int timePeriodOffset,  int sortOrder,  String? premadeDungeonId,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoal() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.difficulty,_that.timePeriodType,_that.categoryType,_that.allowUnorderedCompletion,_that.isDeleted,_that.numberOfUsers,_that.bannerFilename,_that.imagePath,_that.parentPremadeGoal,_that.subGoals,_that.connectedTasks,_that.connectedInfocards,_that.connectedGuidedJournals,_that.connectedHabits,_that.isContainer,_that.timePeriodOffset,_that.sortOrder,_that.premadeDungeonId,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeGoal extends PremadeGoal {
   _PremadeGoal({required this.id, required this.name, required this.description, required this.difficulty, required this.timePeriodType, required this.categoryType, required this.allowUnorderedCompletion, required this.isDeleted, this.numberOfUsers = 0, this.bannerFilename, this.imagePath, this.parentPremadeGoal, final  List<PremadeGoal> subGoals = const [], final  List<PremadeTask> connectedTasks = const [], final  List<PremadeInfocard> connectedInfocards = const [], final  List<PremadeGoalGuidedJournal> connectedGuidedJournals = const [], final  List<PremadeHabit> connectedHabits = const [], this.isContainer = false, this.timePeriodOffset = 0, this.sortOrder = 0, this.premadeDungeonId, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): _subGoals = subGoals,_connectedTasks = connectedTasks,_connectedInfocards = connectedInfocards,_connectedGuidedJournals = connectedGuidedJournals,_connectedHabits = connectedHabits,super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String name;
@override final  String description;
@override final  int difficulty;
@override final  TimePeriodType timePeriodType;
@override final  GoalCategoryType categoryType;
@override final  bool allowUnorderedCompletion;
@override final  bool isDeleted;
@override@JsonKey() final  int numberOfUsers;
@override final  String? bannerFilename;
@override final  String? imagePath;
@override final  PremadeGoal? parentPremadeGoal;
 final  List<PremadeGoal> _subGoals;
@override@JsonKey() List<PremadeGoal> get subGoals {
  if (_subGoals is EqualUnmodifiableListView) return _subGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_subGoals);
}

 final  List<PremadeTask> _connectedTasks;
@override@JsonKey() List<PremadeTask> get connectedTasks {
  if (_connectedTasks is EqualUnmodifiableListView) return _connectedTasks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedTasks);
}

 final  List<PremadeInfocard> _connectedInfocards;
@override@JsonKey() List<PremadeInfocard> get connectedInfocards {
  if (_connectedInfocards is EqualUnmodifiableListView) return _connectedInfocards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedInfocards);
}

 final  List<PremadeGoalGuidedJournal> _connectedGuidedJournals;
@override@JsonKey() List<PremadeGoalGuidedJournal> get connectedGuidedJournals {
  if (_connectedGuidedJournals is EqualUnmodifiableListView) return _connectedGuidedJournals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedGuidedJournals);
}

 final  List<PremadeHabit> _connectedHabits;
@override@JsonKey() List<PremadeHabit> get connectedHabits {
  if (_connectedHabits is EqualUnmodifiableListView) return _connectedHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_connectedHabits);
}

@override@JsonKey() final  bool isContainer;
@override@JsonKey() final  int timePeriodOffset;
@override@JsonKey() final  int sortOrder;
@override final  String? premadeDungeonId;

/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalCopyWith<_PremadeGoal> get copyWith => __$PremadeGoalCopyWithImpl<_PremadeGoal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoal&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType)&&(identical(other.categoryType, categoryType) || other.categoryType == categoryType)&&(identical(other.allowUnorderedCompletion, allowUnorderedCompletion) || other.allowUnorderedCompletion == allowUnorderedCompletion)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.numberOfUsers, numberOfUsers) || other.numberOfUsers == numberOfUsers)&&(identical(other.bannerFilename, bannerFilename) || other.bannerFilename == bannerFilename)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.parentPremadeGoal, parentPremadeGoal) || other.parentPremadeGoal == parentPremadeGoal)&&const DeepCollectionEquality().equals(other._subGoals, _subGoals)&&const DeepCollectionEquality().equals(other._connectedTasks, _connectedTasks)&&const DeepCollectionEquality().equals(other._connectedInfocards, _connectedInfocards)&&const DeepCollectionEquality().equals(other._connectedGuidedJournals, _connectedGuidedJournals)&&const DeepCollectionEquality().equals(other._connectedHabits, _connectedHabits)&&(identical(other.isContainer, isContainer) || other.isContainer == isContainer)&&(identical(other.timePeriodOffset, timePeriodOffset) || other.timePeriodOffset == timePeriodOffset)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,description,difficulty,timePeriodType,categoryType,allowUnorderedCompletion,isDeleted,numberOfUsers,bannerFilename,imagePath,parentPremadeGoal,const DeepCollectionEquality().hash(_subGoals),const DeepCollectionEquality().hash(_connectedTasks),const DeepCollectionEquality().hash(_connectedInfocards),const DeepCollectionEquality().hash(_connectedGuidedJournals),const DeepCollectionEquality().hash(_connectedHabits),isContainer,timePeriodOffset,sortOrder,premadeDungeonId,createdAt,updatedAtUtc]);

@override
String toString() {
  return 'PremadeGoal(id: $id, name: $name, description: $description, difficulty: $difficulty, timePeriodType: $timePeriodType, categoryType: $categoryType, allowUnorderedCompletion: $allowUnorderedCompletion, isDeleted: $isDeleted, numberOfUsers: $numberOfUsers, bannerFilename: $bannerFilename, imagePath: $imagePath, parentPremadeGoal: $parentPremadeGoal, subGoals: $subGoals, connectedTasks: $connectedTasks, connectedInfocards: $connectedInfocards, connectedGuidedJournals: $connectedGuidedJournals, connectedHabits: $connectedHabits, isContainer: $isContainer, timePeriodOffset: $timePeriodOffset, sortOrder: $sortOrder, premadeDungeonId: $premadeDungeonId, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalCopyWith<$Res> implements $PremadeGoalCopyWith<$Res> {
  factory _$PremadeGoalCopyWith(_PremadeGoal value, $Res Function(_PremadeGoal) _then) = __$PremadeGoalCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int difficulty, TimePeriodType timePeriodType, GoalCategoryType categoryType, bool allowUnorderedCompletion, bool isDeleted, int numberOfUsers, String? bannerFilename, String? imagePath, PremadeGoal? parentPremadeGoal, List<PremadeGoal> subGoals, List<PremadeTask> connectedTasks, List<PremadeInfocard> connectedInfocards, List<PremadeGoalGuidedJournal> connectedGuidedJournals, List<PremadeHabit> connectedHabits, bool isContainer, int timePeriodOffset, int sortOrder, String? premadeDungeonId, DateTime? createdAt, DateTime? updatedAtUtc
});


@override $PremadeGoalCopyWith<$Res>? get parentPremadeGoal;

}
/// @nodoc
class __$PremadeGoalCopyWithImpl<$Res>
    implements _$PremadeGoalCopyWith<$Res> {
  __$PremadeGoalCopyWithImpl(this._self, this._then);

  final _PremadeGoal _self;
  final $Res Function(_PremadeGoal) _then;

/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? difficulty = null,Object? timePeriodType = null,Object? categoryType = null,Object? allowUnorderedCompletion = null,Object? isDeleted = null,Object? numberOfUsers = null,Object? bannerFilename = freezed,Object? imagePath = freezed,Object? parentPremadeGoal = freezed,Object? subGoals = null,Object? connectedTasks = null,Object? connectedInfocards = null,Object? connectedGuidedJournals = null,Object? connectedHabits = null,Object? isContainer = null,Object? timePeriodOffset = null,Object? sortOrder = null,Object? premadeDungeonId = freezed,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeGoal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as int,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,categoryType: null == categoryType ? _self.categoryType : categoryType // ignore: cast_nullable_to_non_nullable
as GoalCategoryType,allowUnorderedCompletion: null == allowUnorderedCompletion ? _self.allowUnorderedCompletion : allowUnorderedCompletion // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,numberOfUsers: null == numberOfUsers ? _self.numberOfUsers : numberOfUsers // ignore: cast_nullable_to_non_nullable
as int,bannerFilename: freezed == bannerFilename ? _self.bannerFilename : bannerFilename // ignore: cast_nullable_to_non_nullable
as String?,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,parentPremadeGoal: freezed == parentPremadeGoal ? _self.parentPremadeGoal : parentPremadeGoal // ignore: cast_nullable_to_non_nullable
as PremadeGoal?,subGoals: null == subGoals ? _self._subGoals : subGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,connectedTasks: null == connectedTasks ? _self._connectedTasks : connectedTasks // ignore: cast_nullable_to_non_nullable
as List<PremadeTask>,connectedInfocards: null == connectedInfocards ? _self._connectedInfocards : connectedInfocards // ignore: cast_nullable_to_non_nullable
as List<PremadeInfocard>,connectedGuidedJournals: null == connectedGuidedJournals ? _self._connectedGuidedJournals : connectedGuidedJournals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoalGuidedJournal>,connectedHabits: null == connectedHabits ? _self._connectedHabits : connectedHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,isContainer: null == isContainer ? _self.isContainer : isContainer // ignore: cast_nullable_to_non_nullable
as bool,timePeriodOffset: null == timePeriodOffset ? _self.timePeriodOffset : timePeriodOffset // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,premadeDungeonId: freezed == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of PremadeGoal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeGoalCopyWith<$Res>? get parentPremadeGoal {
    if (_self.parentPremadeGoal == null) {
    return null;
  }

  return $PremadeGoalCopyWith<$Res>(_self.parentPremadeGoal!, (value) {
    return _then(_self.copyWith(parentPremadeGoal: value));
  });
}
}

// dart format on
