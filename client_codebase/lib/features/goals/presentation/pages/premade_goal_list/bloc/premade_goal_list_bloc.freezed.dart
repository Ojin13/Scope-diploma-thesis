// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeGoalListBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalListBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeGoalListBlocEvent()';
}


}

/// @nodoc
class $PremadeGoalListBlocEventCopyWith<$Res>  {
$PremadeGoalListBlocEventCopyWith(PremadeGoalListBlocEvent _, $Res Function(PremadeGoalListBlocEvent) __);
}


/// Adds pattern-matching-related methods to [PremadeGoalListBlocEvent].
extension PremadeGoalListBlocEventPatterns on PremadeGoalListBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchPremadeGoals value)?  watchPremadeGoals,TResult Function( _UpdateSearchQuery value)?  updateSearchQuery,TResult Function( _UpdateCategoryFilter value)?  updateCategoryFilter,TResult Function( _UpdateDurationFilter value)?  updateDurationFilter,TResult Function( _ChangeSortField value)?  changeSortField,TResult Function( _ToggleSortDirection value)?  toggleSortDirection,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchPremadeGoals() when watchPremadeGoals != null:
return watchPremadeGoals(_that);case _UpdateSearchQuery() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdateCategoryFilter() when updateCategoryFilter != null:
return updateCategoryFilter(_that);case _UpdateDurationFilter() when updateDurationFilter != null:
return updateDurationFilter(_that);case _ChangeSortField() when changeSortField != null:
return changeSortField(_that);case _ToggleSortDirection() when toggleSortDirection != null:
return toggleSortDirection(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchPremadeGoals value)  watchPremadeGoals,required TResult Function( _UpdateSearchQuery value)  updateSearchQuery,required TResult Function( _UpdateCategoryFilter value)  updateCategoryFilter,required TResult Function( _UpdateDurationFilter value)  updateDurationFilter,required TResult Function( _ChangeSortField value)  changeSortField,required TResult Function( _ToggleSortDirection value)  toggleSortDirection,}){
final _that = this;
switch (_that) {
case _WatchPremadeGoals():
return watchPremadeGoals(_that);case _UpdateSearchQuery():
return updateSearchQuery(_that);case _UpdateCategoryFilter():
return updateCategoryFilter(_that);case _UpdateDurationFilter():
return updateDurationFilter(_that);case _ChangeSortField():
return changeSortField(_that);case _ToggleSortDirection():
return toggleSortDirection(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchPremadeGoals value)?  watchPremadeGoals,TResult? Function( _UpdateSearchQuery value)?  updateSearchQuery,TResult? Function( _UpdateCategoryFilter value)?  updateCategoryFilter,TResult? Function( _UpdateDurationFilter value)?  updateDurationFilter,TResult? Function( _ChangeSortField value)?  changeSortField,TResult? Function( _ToggleSortDirection value)?  toggleSortDirection,}){
final _that = this;
switch (_that) {
case _WatchPremadeGoals() when watchPremadeGoals != null:
return watchPremadeGoals(_that);case _UpdateSearchQuery() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdateCategoryFilter() when updateCategoryFilter != null:
return updateCategoryFilter(_that);case _UpdateDurationFilter() when updateDurationFilter != null:
return updateDurationFilter(_that);case _ChangeSortField() when changeSortField != null:
return changeSortField(_that);case _ToggleSortDirection() when toggleSortDirection != null:
return toggleSortDirection(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchPremadeGoals,TResult Function( String query)?  updateSearchQuery,TResult Function( GoalCategoryType? category)?  updateCategoryFilter,TResult Function( PremadeGoalDurationFilter? duration)?  updateDurationFilter,TResult Function( PremadeGoalSortField sortField)?  changeSortField,TResult Function()?  toggleSortDirection,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchPremadeGoals() when watchPremadeGoals != null:
return watchPremadeGoals();case _UpdateSearchQuery() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdateCategoryFilter() when updateCategoryFilter != null:
return updateCategoryFilter(_that.category);case _UpdateDurationFilter() when updateDurationFilter != null:
return updateDurationFilter(_that.duration);case _ChangeSortField() when changeSortField != null:
return changeSortField(_that.sortField);case _ToggleSortDirection() when toggleSortDirection != null:
return toggleSortDirection();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchPremadeGoals,required TResult Function( String query)  updateSearchQuery,required TResult Function( GoalCategoryType? category)  updateCategoryFilter,required TResult Function( PremadeGoalDurationFilter? duration)  updateDurationFilter,required TResult Function( PremadeGoalSortField sortField)  changeSortField,required TResult Function()  toggleSortDirection,}) {final _that = this;
switch (_that) {
case _WatchPremadeGoals():
return watchPremadeGoals();case _UpdateSearchQuery():
return updateSearchQuery(_that.query);case _UpdateCategoryFilter():
return updateCategoryFilter(_that.category);case _UpdateDurationFilter():
return updateDurationFilter(_that.duration);case _ChangeSortField():
return changeSortField(_that.sortField);case _ToggleSortDirection():
return toggleSortDirection();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchPremadeGoals,TResult? Function( String query)?  updateSearchQuery,TResult? Function( GoalCategoryType? category)?  updateCategoryFilter,TResult? Function( PremadeGoalDurationFilter? duration)?  updateDurationFilter,TResult? Function( PremadeGoalSortField sortField)?  changeSortField,TResult? Function()?  toggleSortDirection,}) {final _that = this;
switch (_that) {
case _WatchPremadeGoals() when watchPremadeGoals != null:
return watchPremadeGoals();case _UpdateSearchQuery() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdateCategoryFilter() when updateCategoryFilter != null:
return updateCategoryFilter(_that.category);case _UpdateDurationFilter() when updateDurationFilter != null:
return updateDurationFilter(_that.duration);case _ChangeSortField() when changeSortField != null:
return changeSortField(_that.sortField);case _ToggleSortDirection() when toggleSortDirection != null:
return toggleSortDirection();case _:
  return null;

}
}

}

/// @nodoc


class _WatchPremadeGoals implements PremadeGoalListBlocEvent {
  const _WatchPremadeGoals();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchPremadeGoals);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeGoalListBlocEvent.watchPremadeGoals()';
}


}




/// @nodoc


class _UpdateSearchQuery implements PremadeGoalListBlocEvent {
  const _UpdateSearchQuery(this.query);
  

 final  String query;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSearchQueryCopyWith<_UpdateSearchQuery> get copyWith => __$UpdateSearchQueryCopyWithImpl<_UpdateSearchQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSearchQuery&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'PremadeGoalListBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryCopyWith<$Res> implements $PremadeGoalListBlocEventCopyWith<$Res> {
  factory _$UpdateSearchQueryCopyWith(_UpdateSearchQuery value, $Res Function(_UpdateSearchQuery) _then) = __$UpdateSearchQueryCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$UpdateSearchQueryCopyWithImpl<$Res>
    implements _$UpdateSearchQueryCopyWith<$Res> {
  __$UpdateSearchQueryCopyWithImpl(this._self, this._then);

  final _UpdateSearchQuery _self;
  final $Res Function(_UpdateSearchQuery) _then;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQuery(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateCategoryFilter implements PremadeGoalListBlocEvent {
  const _UpdateCategoryFilter(this.category);
  

 final  GoalCategoryType? category;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCategoryFilterCopyWith<_UpdateCategoryFilter> get copyWith => __$UpdateCategoryFilterCopyWithImpl<_UpdateCategoryFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategoryFilter&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'PremadeGoalListBlocEvent.updateCategoryFilter(category: $category)';
}


}

/// @nodoc
abstract mixin class _$UpdateCategoryFilterCopyWith<$Res> implements $PremadeGoalListBlocEventCopyWith<$Res> {
  factory _$UpdateCategoryFilterCopyWith(_UpdateCategoryFilter value, $Res Function(_UpdateCategoryFilter) _then) = __$UpdateCategoryFilterCopyWithImpl;
@useResult
$Res call({
 GoalCategoryType? category
});




}
/// @nodoc
class __$UpdateCategoryFilterCopyWithImpl<$Res>
    implements _$UpdateCategoryFilterCopyWith<$Res> {
  __$UpdateCategoryFilterCopyWithImpl(this._self, this._then);

  final _UpdateCategoryFilter _self;
  final $Res Function(_UpdateCategoryFilter) _then;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(_UpdateCategoryFilter(
freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,
  ));
}


}

/// @nodoc


class _UpdateDurationFilter implements PremadeGoalListBlocEvent {
  const _UpdateDurationFilter(this.duration);
  

 final  PremadeGoalDurationFilter? duration;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateDurationFilterCopyWith<_UpdateDurationFilter> get copyWith => __$UpdateDurationFilterCopyWithImpl<_UpdateDurationFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateDurationFilter&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,duration);

@override
String toString() {
  return 'PremadeGoalListBlocEvent.updateDurationFilter(duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$UpdateDurationFilterCopyWith<$Res> implements $PremadeGoalListBlocEventCopyWith<$Res> {
  factory _$UpdateDurationFilterCopyWith(_UpdateDurationFilter value, $Res Function(_UpdateDurationFilter) _then) = __$UpdateDurationFilterCopyWithImpl;
@useResult
$Res call({
 PremadeGoalDurationFilter? duration
});




}
/// @nodoc
class __$UpdateDurationFilterCopyWithImpl<$Res>
    implements _$UpdateDurationFilterCopyWith<$Res> {
  __$UpdateDurationFilterCopyWithImpl(this._self, this._then);

  final _UpdateDurationFilter _self;
  final $Res Function(_UpdateDurationFilter) _then;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? duration = freezed,}) {
  return _then(_UpdateDurationFilter(
freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as PremadeGoalDurationFilter?,
  ));
}


}

/// @nodoc


class _ChangeSortField implements PremadeGoalListBlocEvent {
  const _ChangeSortField(this.sortField);
  

 final  PremadeGoalSortField sortField;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortFieldCopyWith<_ChangeSortField> get copyWith => __$ChangeSortFieldCopyWithImpl<_ChangeSortField>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSortField&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,sortField);

@override
String toString() {
  return 'PremadeGoalListBlocEvent.changeSortField(sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortFieldCopyWith<$Res> implements $PremadeGoalListBlocEventCopyWith<$Res> {
  factory _$ChangeSortFieldCopyWith(_ChangeSortField value, $Res Function(_ChangeSortField) _then) = __$ChangeSortFieldCopyWithImpl;
@useResult
$Res call({
 PremadeGoalSortField sortField
});




}
/// @nodoc
class __$ChangeSortFieldCopyWithImpl<$Res>
    implements _$ChangeSortFieldCopyWith<$Res> {
  __$ChangeSortFieldCopyWithImpl(this._self, this._then);

  final _ChangeSortField _self;
  final $Res Function(_ChangeSortField) _then;

/// Create a copy of PremadeGoalListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortField = null,}) {
  return _then(_ChangeSortField(
null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeGoalSortField,
  ));
}


}

/// @nodoc


class _ToggleSortDirection implements PremadeGoalListBlocEvent {
  const _ToggleSortDirection();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleSortDirection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeGoalListBlocEvent.toggleSortDirection()';
}


}




/// @nodoc
mixin _$PremadeGoalListBlocState {

 PremadeGoalListBlocStatus get blocStatus; List<PremadeGoal> get premadeGoals; List<PremadeGoal> get filteredGoals; String get searchQuery; Map<String, Goal?> get existingGoalsMap; GoalCategoryType? get selectedCategory; PremadeGoalDurationFilter? get selectedDuration; PremadeGoalSortField get sortField; PremadeGoalSortDirection get sortDirection;
/// Create a copy of PremadeGoalListBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalListBlocStateCopyWith<PremadeGoalListBlocState> get copyWith => _$PremadeGoalListBlocStateCopyWithImpl<PremadeGoalListBlocState>(this as PremadeGoalListBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.premadeGoals, premadeGoals)&&const DeepCollectionEquality().equals(other.filteredGoals, filteredGoals)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other.existingGoalsMap, existingGoalsMap)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedDuration, selectedDuration) || other.selectedDuration == selectedDuration)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&(identical(other.sortDirection, sortDirection) || other.sortDirection == sortDirection));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(premadeGoals),const DeepCollectionEquality().hash(filteredGoals),searchQuery,const DeepCollectionEquality().hash(existingGoalsMap),selectedCategory,selectedDuration,sortField,sortDirection);

@override
String toString() {
  return 'PremadeGoalListBlocState(blocStatus: $blocStatus, premadeGoals: $premadeGoals, filteredGoals: $filteredGoals, searchQuery: $searchQuery, existingGoalsMap: $existingGoalsMap, selectedCategory: $selectedCategory, selectedDuration: $selectedDuration, sortField: $sortField, sortDirection: $sortDirection)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalListBlocStateCopyWith<$Res>  {
  factory $PremadeGoalListBlocStateCopyWith(PremadeGoalListBlocState value, $Res Function(PremadeGoalListBlocState) _then) = _$PremadeGoalListBlocStateCopyWithImpl;
@useResult
$Res call({
 PremadeGoalListBlocStatus blocStatus, List<PremadeGoal> premadeGoals, List<PremadeGoal> filteredGoals, String searchQuery, Map<String, Goal?> existingGoalsMap, GoalCategoryType? selectedCategory, PremadeGoalDurationFilter? selectedDuration, PremadeGoalSortField sortField, PremadeGoalSortDirection sortDirection
});




}
/// @nodoc
class _$PremadeGoalListBlocStateCopyWithImpl<$Res>
    implements $PremadeGoalListBlocStateCopyWith<$Res> {
  _$PremadeGoalListBlocStateCopyWithImpl(this._self, this._then);

  final PremadeGoalListBlocState _self;
  final $Res Function(PremadeGoalListBlocState) _then;

/// Create a copy of PremadeGoalListBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? premadeGoals = null,Object? filteredGoals = null,Object? searchQuery = null,Object? existingGoalsMap = null,Object? selectedCategory = freezed,Object? selectedDuration = freezed,Object? sortField = null,Object? sortDirection = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as PremadeGoalListBlocStatus,premadeGoals: null == premadeGoals ? _self.premadeGoals : premadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,filteredGoals: null == filteredGoals ? _self.filteredGoals : filteredGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingGoalsMap: null == existingGoalsMap ? _self.existingGoalsMap : existingGoalsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Goal?>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,selectedDuration: freezed == selectedDuration ? _self.selectedDuration : selectedDuration // ignore: cast_nullable_to_non_nullable
as PremadeGoalDurationFilter?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeGoalSortField,sortDirection: null == sortDirection ? _self.sortDirection : sortDirection // ignore: cast_nullable_to_non_nullable
as PremadeGoalSortDirection,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeGoalListBlocState].
extension PremadeGoalListBlocStatePatterns on PremadeGoalListBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalListBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalListBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalListBlocState value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalListBlocState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalListBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalListBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PremadeGoalListBlocStatus blocStatus,  List<PremadeGoal> premadeGoals,  List<PremadeGoal> filteredGoals,  String searchQuery,  Map<String, Goal?> existingGoalsMap,  GoalCategoryType? selectedCategory,  PremadeGoalDurationFilter? selectedDuration,  PremadeGoalSortField sortField,  PremadeGoalSortDirection sortDirection)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalListBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeGoals,_that.filteredGoals,_that.searchQuery,_that.existingGoalsMap,_that.selectedCategory,_that.selectedDuration,_that.sortField,_that.sortDirection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PremadeGoalListBlocStatus blocStatus,  List<PremadeGoal> premadeGoals,  List<PremadeGoal> filteredGoals,  String searchQuery,  Map<String, Goal?> existingGoalsMap,  GoalCategoryType? selectedCategory,  PremadeGoalDurationFilter? selectedDuration,  PremadeGoalSortField sortField,  PremadeGoalSortDirection sortDirection)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalListBlocState():
return $default(_that.blocStatus,_that.premadeGoals,_that.filteredGoals,_that.searchQuery,_that.existingGoalsMap,_that.selectedCategory,_that.selectedDuration,_that.sortField,_that.sortDirection);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PremadeGoalListBlocStatus blocStatus,  List<PremadeGoal> premadeGoals,  List<PremadeGoal> filteredGoals,  String searchQuery,  Map<String, Goal?> existingGoalsMap,  GoalCategoryType? selectedCategory,  PremadeGoalDurationFilter? selectedDuration,  PremadeGoalSortField sortField,  PremadeGoalSortDirection sortDirection)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalListBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeGoals,_that.filteredGoals,_that.searchQuery,_that.existingGoalsMap,_that.selectedCategory,_that.selectedDuration,_that.sortField,_that.sortDirection);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeGoalListBlocState implements PremadeGoalListBlocState {
  const _PremadeGoalListBlocState({this.blocStatus = PremadeGoalListBlocStatus.loading, final  List<PremadeGoal> premadeGoals = const [], final  List<PremadeGoal> filteredGoals = const [], this.searchQuery = '', final  Map<String, Goal?> existingGoalsMap = const {}, this.selectedCategory, this.selectedDuration, this.sortField = PremadeGoalSortField.popularity, this.sortDirection = PremadeGoalSortDirection.descending}): _premadeGoals = premadeGoals,_filteredGoals = filteredGoals,_existingGoalsMap = existingGoalsMap;
  

@override@JsonKey() final  PremadeGoalListBlocStatus blocStatus;
 final  List<PremadeGoal> _premadeGoals;
@override@JsonKey() List<PremadeGoal> get premadeGoals {
  if (_premadeGoals is EqualUnmodifiableListView) return _premadeGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_premadeGoals);
}

 final  List<PremadeGoal> _filteredGoals;
@override@JsonKey() List<PremadeGoal> get filteredGoals {
  if (_filteredGoals is EqualUnmodifiableListView) return _filteredGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredGoals);
}

@override@JsonKey() final  String searchQuery;
 final  Map<String, Goal?> _existingGoalsMap;
@override@JsonKey() Map<String, Goal?> get existingGoalsMap {
  if (_existingGoalsMap is EqualUnmodifiableMapView) return _existingGoalsMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_existingGoalsMap);
}

@override final  GoalCategoryType? selectedCategory;
@override final  PremadeGoalDurationFilter? selectedDuration;
@override@JsonKey() final  PremadeGoalSortField sortField;
@override@JsonKey() final  PremadeGoalSortDirection sortDirection;

/// Create a copy of PremadeGoalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalListBlocStateCopyWith<_PremadeGoalListBlocState> get copyWith => __$PremadeGoalListBlocStateCopyWithImpl<_PremadeGoalListBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._premadeGoals, _premadeGoals)&&const DeepCollectionEquality().equals(other._filteredGoals, _filteredGoals)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other._existingGoalsMap, _existingGoalsMap)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.selectedDuration, selectedDuration) || other.selectedDuration == selectedDuration)&&(identical(other.sortField, sortField) || other.sortField == sortField)&&(identical(other.sortDirection, sortDirection) || other.sortDirection == sortDirection));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_premadeGoals),const DeepCollectionEquality().hash(_filteredGoals),searchQuery,const DeepCollectionEquality().hash(_existingGoalsMap),selectedCategory,selectedDuration,sortField,sortDirection);

@override
String toString() {
  return 'PremadeGoalListBlocState(blocStatus: $blocStatus, premadeGoals: $premadeGoals, filteredGoals: $filteredGoals, searchQuery: $searchQuery, existingGoalsMap: $existingGoalsMap, selectedCategory: $selectedCategory, selectedDuration: $selectedDuration, sortField: $sortField, sortDirection: $sortDirection)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalListBlocStateCopyWith<$Res> implements $PremadeGoalListBlocStateCopyWith<$Res> {
  factory _$PremadeGoalListBlocStateCopyWith(_PremadeGoalListBlocState value, $Res Function(_PremadeGoalListBlocState) _then) = __$PremadeGoalListBlocStateCopyWithImpl;
@override @useResult
$Res call({
 PremadeGoalListBlocStatus blocStatus, List<PremadeGoal> premadeGoals, List<PremadeGoal> filteredGoals, String searchQuery, Map<String, Goal?> existingGoalsMap, GoalCategoryType? selectedCategory, PremadeGoalDurationFilter? selectedDuration, PremadeGoalSortField sortField, PremadeGoalSortDirection sortDirection
});




}
/// @nodoc
class __$PremadeGoalListBlocStateCopyWithImpl<$Res>
    implements _$PremadeGoalListBlocStateCopyWith<$Res> {
  __$PremadeGoalListBlocStateCopyWithImpl(this._self, this._then);

  final _PremadeGoalListBlocState _self;
  final $Res Function(_PremadeGoalListBlocState) _then;

/// Create a copy of PremadeGoalListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? premadeGoals = null,Object? filteredGoals = null,Object? searchQuery = null,Object? existingGoalsMap = null,Object? selectedCategory = freezed,Object? selectedDuration = freezed,Object? sortField = null,Object? sortDirection = null,}) {
  return _then(_PremadeGoalListBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as PremadeGoalListBlocStatus,premadeGoals: null == premadeGoals ? _self._premadeGoals : premadeGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,filteredGoals: null == filteredGoals ? _self._filteredGoals : filteredGoals // ignore: cast_nullable_to_non_nullable
as List<PremadeGoal>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingGoalsMap: null == existingGoalsMap ? _self._existingGoalsMap : existingGoalsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Goal?>,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,selectedDuration: freezed == selectedDuration ? _self.selectedDuration : selectedDuration // ignore: cast_nullable_to_non_nullable
as PremadeGoalDurationFilter?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeGoalSortField,sortDirection: null == sortDirection ? _self.sortDirection : sortDirection // ignore: cast_nullable_to_non_nullable
as PremadeGoalSortDirection,
  ));
}


}

// dart format on
