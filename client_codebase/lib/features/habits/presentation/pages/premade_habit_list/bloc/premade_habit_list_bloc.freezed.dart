// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_habit_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeHabitListBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitListBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeHabitListBlocEvent()';
}


}

/// @nodoc
class $PremadeHabitListBlocEventCopyWith<$Res>  {
$PremadeHabitListBlocEventCopyWith(PremadeHabitListBlocEvent _, $Res Function(PremadeHabitListBlocEvent) __);
}


/// Adds pattern-matching-related methods to [PremadeHabitListBlocEvent].
extension PremadeHabitListBlocEventPatterns on PremadeHabitListBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchPremadeHabitsEvent value)?  watchPremadeHabits,TResult Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult Function( _UpdateHabitTypeFilterEvent value)?  updateHabitTypeFilter,TResult Function( _UpdateCategoryFilterEvent value)?  updateCategoryFilter,TResult Function( _ChangeSortFieldEvent value)?  changeSortField,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent() when watchPremadeHabits != null:
return watchPremadeHabits(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdateHabitTypeFilterEvent() when updateHabitTypeFilter != null:
return updateHabitTypeFilter(_that);case _UpdateCategoryFilterEvent() when updateCategoryFilter != null:
return updateCategoryFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchPremadeHabitsEvent value)  watchPremadeHabits,required TResult Function( _UpdateSearchQueryEvent value)  updateSearchQuery,required TResult Function( _UpdateHabitTypeFilterEvent value)  updateHabitTypeFilter,required TResult Function( _UpdateCategoryFilterEvent value)  updateCategoryFilter,required TResult Function( _ChangeSortFieldEvent value)  changeSortField,}){
final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent():
return watchPremadeHabits(_that);case _UpdateSearchQueryEvent():
return updateSearchQuery(_that);case _UpdateHabitTypeFilterEvent():
return updateHabitTypeFilter(_that);case _UpdateCategoryFilterEvent():
return updateCategoryFilter(_that);case _ChangeSortFieldEvent():
return changeSortField(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchPremadeHabitsEvent value)?  watchPremadeHabits,TResult? Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult? Function( _UpdateHabitTypeFilterEvent value)?  updateHabitTypeFilter,TResult? Function( _UpdateCategoryFilterEvent value)?  updateCategoryFilter,TResult? Function( _ChangeSortFieldEvent value)?  changeSortField,}){
final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent() when watchPremadeHabits != null:
return watchPremadeHabits(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that);case _UpdateHabitTypeFilterEvent() when updateHabitTypeFilter != null:
return updateHabitTypeFilter(_that);case _UpdateCategoryFilterEvent() when updateCategoryFilter != null:
return updateCategoryFilter(_that);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchPremadeHabits,TResult Function( String query)?  updateSearchQuery,TResult Function( PremadeHabitTypeFilter typeFilter)?  updateHabitTypeFilter,TResult Function( HabitCategoryType? category)?  updateCategoryFilter,TResult Function( PremadeHabitSortField sortField)?  changeSortField,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent() when watchPremadeHabits != null:
return watchPremadeHabits();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdateHabitTypeFilterEvent() when updateHabitTypeFilter != null:
return updateHabitTypeFilter(_that.typeFilter);case _UpdateCategoryFilterEvent() when updateCategoryFilter != null:
return updateCategoryFilter(_that.category);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.sortField);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchPremadeHabits,required TResult Function( String query)  updateSearchQuery,required TResult Function( PremadeHabitTypeFilter typeFilter)  updateHabitTypeFilter,required TResult Function( HabitCategoryType? category)  updateCategoryFilter,required TResult Function( PremadeHabitSortField sortField)  changeSortField,}) {final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent():
return watchPremadeHabits();case _UpdateSearchQueryEvent():
return updateSearchQuery(_that.query);case _UpdateHabitTypeFilterEvent():
return updateHabitTypeFilter(_that.typeFilter);case _UpdateCategoryFilterEvent():
return updateCategoryFilter(_that.category);case _ChangeSortFieldEvent():
return changeSortField(_that.sortField);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchPremadeHabits,TResult? Function( String query)?  updateSearchQuery,TResult? Function( PremadeHabitTypeFilter typeFilter)?  updateHabitTypeFilter,TResult? Function( HabitCategoryType? category)?  updateCategoryFilter,TResult? Function( PremadeHabitSortField sortField)?  changeSortField,}) {final _that = this;
switch (_that) {
case _WatchPremadeHabitsEvent() when watchPremadeHabits != null:
return watchPremadeHabits();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdateHabitTypeFilterEvent() when updateHabitTypeFilter != null:
return updateHabitTypeFilter(_that.typeFilter);case _UpdateCategoryFilterEvent() when updateCategoryFilter != null:
return updateCategoryFilter(_that.category);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.sortField);case _:
  return null;

}
}

}

/// @nodoc


class _WatchPremadeHabitsEvent implements PremadeHabitListBlocEvent {
  const _WatchPremadeHabitsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchPremadeHabitsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeHabitListBlocEvent.watchPremadeHabits()';
}


}




/// @nodoc


class _UpdateSearchQueryEvent implements PremadeHabitListBlocEvent {
  const _UpdateSearchQueryEvent(this.query);
  

 final  String query;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSearchQueryEventCopyWith<_UpdateSearchQueryEvent> get copyWith => __$UpdateSearchQueryEventCopyWithImpl<_UpdateSearchQueryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSearchQueryEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'PremadeHabitListBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryEventCopyWith<$Res> implements $PremadeHabitListBlocEventCopyWith<$Res> {
  factory _$UpdateSearchQueryEventCopyWith(_UpdateSearchQueryEvent value, $Res Function(_UpdateSearchQueryEvent) _then) = __$UpdateSearchQueryEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$UpdateSearchQueryEventCopyWithImpl<$Res>
    implements _$UpdateSearchQueryEventCopyWith<$Res> {
  __$UpdateSearchQueryEventCopyWithImpl(this._self, this._then);

  final _UpdateSearchQueryEvent _self;
  final $Res Function(_UpdateSearchQueryEvent) _then;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQueryEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateHabitTypeFilterEvent implements PremadeHabitListBlocEvent {
  const _UpdateHabitTypeFilterEvent(this.typeFilter);
  

 final  PremadeHabitTypeFilter typeFilter;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateHabitTypeFilterEventCopyWith<_UpdateHabitTypeFilterEvent> get copyWith => __$UpdateHabitTypeFilterEventCopyWithImpl<_UpdateHabitTypeFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateHabitTypeFilterEvent&&(identical(other.typeFilter, typeFilter) || other.typeFilter == typeFilter));
}


@override
int get hashCode => Object.hash(runtimeType,typeFilter);

@override
String toString() {
  return 'PremadeHabitListBlocEvent.updateHabitTypeFilter(typeFilter: $typeFilter)';
}


}

/// @nodoc
abstract mixin class _$UpdateHabitTypeFilterEventCopyWith<$Res> implements $PremadeHabitListBlocEventCopyWith<$Res> {
  factory _$UpdateHabitTypeFilterEventCopyWith(_UpdateHabitTypeFilterEvent value, $Res Function(_UpdateHabitTypeFilterEvent) _then) = __$UpdateHabitTypeFilterEventCopyWithImpl;
@useResult
$Res call({
 PremadeHabitTypeFilter typeFilter
});




}
/// @nodoc
class __$UpdateHabitTypeFilterEventCopyWithImpl<$Res>
    implements _$UpdateHabitTypeFilterEventCopyWith<$Res> {
  __$UpdateHabitTypeFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateHabitTypeFilterEvent _self;
  final $Res Function(_UpdateHabitTypeFilterEvent) _then;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? typeFilter = null,}) {
  return _then(_UpdateHabitTypeFilterEvent(
null == typeFilter ? _self.typeFilter : typeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,
  ));
}


}

/// @nodoc


class _UpdateCategoryFilterEvent implements PremadeHabitListBlocEvent {
  const _UpdateCategoryFilterEvent(this.category);
  

 final  HabitCategoryType? category;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCategoryFilterEventCopyWith<_UpdateCategoryFilterEvent> get copyWith => __$UpdateCategoryFilterEventCopyWithImpl<_UpdateCategoryFilterEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategoryFilterEvent&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'PremadeHabitListBlocEvent.updateCategoryFilter(category: $category)';
}


}

/// @nodoc
abstract mixin class _$UpdateCategoryFilterEventCopyWith<$Res> implements $PremadeHabitListBlocEventCopyWith<$Res> {
  factory _$UpdateCategoryFilterEventCopyWith(_UpdateCategoryFilterEvent value, $Res Function(_UpdateCategoryFilterEvent) _then) = __$UpdateCategoryFilterEventCopyWithImpl;
@useResult
$Res call({
 HabitCategoryType? category
});




}
/// @nodoc
class __$UpdateCategoryFilterEventCopyWithImpl<$Res>
    implements _$UpdateCategoryFilterEventCopyWith<$Res> {
  __$UpdateCategoryFilterEventCopyWithImpl(this._self, this._then);

  final _UpdateCategoryFilterEvent _self;
  final $Res Function(_UpdateCategoryFilterEvent) _then;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(_UpdateCategoryFilterEvent(
freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,
  ));
}


}

/// @nodoc


class _ChangeSortFieldEvent implements PremadeHabitListBlocEvent {
  const _ChangeSortFieldEvent(this.sortField);
  

 final  PremadeHabitSortField sortField;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeSortFieldEventCopyWith<_ChangeSortFieldEvent> get copyWith => __$ChangeSortFieldEventCopyWithImpl<_ChangeSortFieldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeSortFieldEvent&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,sortField);

@override
String toString() {
  return 'PremadeHabitListBlocEvent.changeSortField(sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortFieldEventCopyWith<$Res> implements $PremadeHabitListBlocEventCopyWith<$Res> {
  factory _$ChangeSortFieldEventCopyWith(_ChangeSortFieldEvent value, $Res Function(_ChangeSortFieldEvent) _then) = __$ChangeSortFieldEventCopyWithImpl;
@useResult
$Res call({
 PremadeHabitSortField sortField
});




}
/// @nodoc
class __$ChangeSortFieldEventCopyWithImpl<$Res>
    implements _$ChangeSortFieldEventCopyWith<$Res> {
  __$ChangeSortFieldEventCopyWithImpl(this._self, this._then);

  final _ChangeSortFieldEvent _self;
  final $Res Function(_ChangeSortFieldEvent) _then;

/// Create a copy of PremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortField = null,}) {
  return _then(_ChangeSortFieldEvent(
null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}


}

/// @nodoc
mixin _$PremadeHabitListBlocState {

 PremadeHabitListBlocStatus get blocStatus; List<PremadeHabit> get premadeHabits; List<PremadeHabit> get filteredHabits; String get searchQuery; Map<String, Habit?> get existingHabitsMap; PremadeHabitTypeFilter get habitTypeFilter; HabitCategoryType? get selectedCategory; PremadeHabitSortField get sortField;
/// Create a copy of PremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitListBlocStateCopyWith<PremadeHabitListBlocState> get copyWith => _$PremadeHabitListBlocStateCopyWithImpl<PremadeHabitListBlocState>(this as PremadeHabitListBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.premadeHabits, premadeHabits)&&const DeepCollectionEquality().equals(other.filteredHabits, filteredHabits)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other.existingHabitsMap, existingHabitsMap)&&(identical(other.habitTypeFilter, habitTypeFilter) || other.habitTypeFilter == habitTypeFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(premadeHabits),const DeepCollectionEquality().hash(filteredHabits),searchQuery,const DeepCollectionEquality().hash(existingHabitsMap),habitTypeFilter,selectedCategory,sortField);

@override
String toString() {
  return 'PremadeHabitListBlocState(blocStatus: $blocStatus, premadeHabits: $premadeHabits, filteredHabits: $filteredHabits, searchQuery: $searchQuery, existingHabitsMap: $existingHabitsMap, habitTypeFilter: $habitTypeFilter, selectedCategory: $selectedCategory, sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitListBlocStateCopyWith<$Res>  {
  factory $PremadeHabitListBlocStateCopyWith(PremadeHabitListBlocState value, $Res Function(PremadeHabitListBlocState) _then) = _$PremadeHabitListBlocStateCopyWithImpl;
@useResult
$Res call({
 PremadeHabitListBlocStatus blocStatus, List<PremadeHabit> premadeHabits, List<PremadeHabit> filteredHabits, String searchQuery, Map<String, Habit?> existingHabitsMap, PremadeHabitTypeFilter habitTypeFilter, HabitCategoryType? selectedCategory, PremadeHabitSortField sortField
});




}
/// @nodoc
class _$PremadeHabitListBlocStateCopyWithImpl<$Res>
    implements $PremadeHabitListBlocStateCopyWith<$Res> {
  _$PremadeHabitListBlocStateCopyWithImpl(this._self, this._then);

  final PremadeHabitListBlocState _self;
  final $Res Function(PremadeHabitListBlocState) _then;

/// Create a copy of PremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? premadeHabits = null,Object? filteredHabits = null,Object? searchQuery = null,Object? existingHabitsMap = null,Object? habitTypeFilter = null,Object? selectedCategory = freezed,Object? sortField = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as PremadeHabitListBlocStatus,premadeHabits: null == premadeHabits ? _self.premadeHabits : premadeHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,filteredHabits: null == filteredHabits ? _self.filteredHabits : filteredHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingHabitsMap: null == existingHabitsMap ? _self.existingHabitsMap : existingHabitsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Habit?>,habitTypeFilter: null == habitTypeFilter ? _self.habitTypeFilter : habitTypeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeHabitListBlocState].
extension PremadeHabitListBlocStatePatterns on PremadeHabitListBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeHabitListBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeHabitListBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeHabitListBlocState value)  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitListBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeHabitListBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeHabitListBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PremadeHabitListBlocStatus blocStatus,  List<PremadeHabit> premadeHabits,  List<PremadeHabit> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeHabitListBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PremadeHabitListBlocStatus blocStatus,  List<PremadeHabit> premadeHabits,  List<PremadeHabit> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitListBlocState():
return $default(_that.blocStatus,_that.premadeHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PremadeHabitListBlocStatus blocStatus,  List<PremadeHabit> premadeHabits,  List<PremadeHabit> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)?  $default,) {final _that = this;
switch (_that) {
case _PremadeHabitListBlocState() when $default != null:
return $default(_that.blocStatus,_that.premadeHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeHabitListBlocState implements PremadeHabitListBlocState {
  const _PremadeHabitListBlocState({this.blocStatus = PremadeHabitListBlocStatus.loading, final  List<PremadeHabit> premadeHabits = const [], final  List<PremadeHabit> filteredHabits = const [], this.searchQuery = '', final  Map<String, Habit?> existingHabitsMap = const {}, this.habitTypeFilter = PremadeHabitTypeFilter.all, this.selectedCategory, this.sortField = PremadeHabitSortField.popularity}): _premadeHabits = premadeHabits,_filteredHabits = filteredHabits,_existingHabitsMap = existingHabitsMap;
  

@override@JsonKey() final  PremadeHabitListBlocStatus blocStatus;
 final  List<PremadeHabit> _premadeHabits;
@override@JsonKey() List<PremadeHabit> get premadeHabits {
  if (_premadeHabits is EqualUnmodifiableListView) return _premadeHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_premadeHabits);
}

 final  List<PremadeHabit> _filteredHabits;
@override@JsonKey() List<PremadeHabit> get filteredHabits {
  if (_filteredHabits is EqualUnmodifiableListView) return _filteredHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredHabits);
}

@override@JsonKey() final  String searchQuery;
 final  Map<String, Habit?> _existingHabitsMap;
@override@JsonKey() Map<String, Habit?> get existingHabitsMap {
  if (_existingHabitsMap is EqualUnmodifiableMapView) return _existingHabitsMap;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_existingHabitsMap);
}

@override@JsonKey() final  PremadeHabitTypeFilter habitTypeFilter;
@override final  HabitCategoryType? selectedCategory;
@override@JsonKey() final  PremadeHabitSortField sortField;

/// Create a copy of PremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeHabitListBlocStateCopyWith<_PremadeHabitListBlocState> get copyWith => __$PremadeHabitListBlocStateCopyWithImpl<_PremadeHabitListBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeHabitListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._premadeHabits, _premadeHabits)&&const DeepCollectionEquality().equals(other._filteredHabits, _filteredHabits)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other._existingHabitsMap, _existingHabitsMap)&&(identical(other.habitTypeFilter, habitTypeFilter) || other.habitTypeFilter == habitTypeFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_premadeHabits),const DeepCollectionEquality().hash(_filteredHabits),searchQuery,const DeepCollectionEquality().hash(_existingHabitsMap),habitTypeFilter,selectedCategory,sortField);

@override
String toString() {
  return 'PremadeHabitListBlocState(blocStatus: $blocStatus, premadeHabits: $premadeHabits, filteredHabits: $filteredHabits, searchQuery: $searchQuery, existingHabitsMap: $existingHabitsMap, habitTypeFilter: $habitTypeFilter, selectedCategory: $selectedCategory, sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$PremadeHabitListBlocStateCopyWith<$Res> implements $PremadeHabitListBlocStateCopyWith<$Res> {
  factory _$PremadeHabitListBlocStateCopyWith(_PremadeHabitListBlocState value, $Res Function(_PremadeHabitListBlocState) _then) = __$PremadeHabitListBlocStateCopyWithImpl;
@override @useResult
$Res call({
 PremadeHabitListBlocStatus blocStatus, List<PremadeHabit> premadeHabits, List<PremadeHabit> filteredHabits, String searchQuery, Map<String, Habit?> existingHabitsMap, PremadeHabitTypeFilter habitTypeFilter, HabitCategoryType? selectedCategory, PremadeHabitSortField sortField
});




}
/// @nodoc
class __$PremadeHabitListBlocStateCopyWithImpl<$Res>
    implements _$PremadeHabitListBlocStateCopyWith<$Res> {
  __$PremadeHabitListBlocStateCopyWithImpl(this._self, this._then);

  final _PremadeHabitListBlocState _self;
  final $Res Function(_PremadeHabitListBlocState) _then;

/// Create a copy of PremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? premadeHabits = null,Object? filteredHabits = null,Object? searchQuery = null,Object? existingHabitsMap = null,Object? habitTypeFilter = null,Object? selectedCategory = freezed,Object? sortField = null,}) {
  return _then(_PremadeHabitListBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as PremadeHabitListBlocStatus,premadeHabits: null == premadeHabits ? _self._premadeHabits : premadeHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,filteredHabits: null == filteredHabits ? _self._filteredHabits : filteredHabits // ignore: cast_nullable_to_non_nullable
as List<PremadeHabit>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingHabitsMap: null == existingHabitsMap ? _self._existingHabitsMap : existingHabitsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Habit?>,habitTypeFilter: null == habitTypeFilter ? _self.habitTypeFilter : habitTypeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}


}

// dart format on
