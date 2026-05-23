// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_premade_habit_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomPremadeHabitListBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomPremadeHabitListBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomPremadeHabitListBlocEvent()';
}


}

/// @nodoc
class $CustomPremadeHabitListBlocEventCopyWith<$Res>  {
$CustomPremadeHabitListBlocEventCopyWith(CustomPremadeHabitListBlocEvent _, $Res Function(CustomPremadeHabitListBlocEvent) __);
}


/// Adds pattern-matching-related methods to [CustomPremadeHabitListBlocEvent].
extension CustomPremadeHabitListBlocEventPatterns on CustomPremadeHabitListBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadCustomPremadeHabitsEvent value)?  loadCustomPremadeHabits,TResult Function( _RefreshEvent value)?  refresh,TResult Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult Function( _UpdateHabitTypeFilterEvent value)?  updateHabitTypeFilter,TResult Function( _UpdateCategoryFilterEvent value)?  updateCategoryFilter,TResult Function( _ChangeSortFieldEvent value)?  changeSortField,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent() when loadCustomPremadeHabits != null:
return loadCustomPremadeHabits(_that);case _RefreshEvent() when refresh != null:
return refresh(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadCustomPremadeHabitsEvent value)  loadCustomPremadeHabits,required TResult Function( _RefreshEvent value)  refresh,required TResult Function( _UpdateSearchQueryEvent value)  updateSearchQuery,required TResult Function( _UpdateHabitTypeFilterEvent value)  updateHabitTypeFilter,required TResult Function( _UpdateCategoryFilterEvent value)  updateCategoryFilter,required TResult Function( _ChangeSortFieldEvent value)  changeSortField,}){
final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent():
return loadCustomPremadeHabits(_that);case _RefreshEvent():
return refresh(_that);case _UpdateSearchQueryEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadCustomPremadeHabitsEvent value)?  loadCustomPremadeHabits,TResult? Function( _RefreshEvent value)?  refresh,TResult? Function( _UpdateSearchQueryEvent value)?  updateSearchQuery,TResult? Function( _UpdateHabitTypeFilterEvent value)?  updateHabitTypeFilter,TResult? Function( _UpdateCategoryFilterEvent value)?  updateCategoryFilter,TResult? Function( _ChangeSortFieldEvent value)?  changeSortField,}){
final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent() when loadCustomPremadeHabits != null:
return loadCustomPremadeHabits(_that);case _RefreshEvent() when refresh != null:
return refresh(_that);case _UpdateSearchQueryEvent() when updateSearchQuery != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool forceRefresh)?  loadCustomPremadeHabits,TResult Function()?  refresh,TResult Function( String query)?  updateSearchQuery,TResult Function( PremadeHabitTypeFilter typeFilter)?  updateHabitTypeFilter,TResult Function( HabitCategoryType? category)?  updateCategoryFilter,TResult Function( PremadeHabitSortField sortField)?  changeSortField,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent() when loadCustomPremadeHabits != null:
return loadCustomPremadeHabits(_that.forceRefresh);case _RefreshEvent() when refresh != null:
return refresh();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool forceRefresh)  loadCustomPremadeHabits,required TResult Function()  refresh,required TResult Function( String query)  updateSearchQuery,required TResult Function( PremadeHabitTypeFilter typeFilter)  updateHabitTypeFilter,required TResult Function( HabitCategoryType? category)  updateCategoryFilter,required TResult Function( PremadeHabitSortField sortField)  changeSortField,}) {final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent():
return loadCustomPremadeHabits(_that.forceRefresh);case _RefreshEvent():
return refresh();case _UpdateSearchQueryEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool forceRefresh)?  loadCustomPremadeHabits,TResult? Function()?  refresh,TResult? Function( String query)?  updateSearchQuery,TResult? Function( PremadeHabitTypeFilter typeFilter)?  updateHabitTypeFilter,TResult? Function( HabitCategoryType? category)?  updateCategoryFilter,TResult? Function( PremadeHabitSortField sortField)?  changeSortField,}) {final _that = this;
switch (_that) {
case _LoadCustomPremadeHabitsEvent() when loadCustomPremadeHabits != null:
return loadCustomPremadeHabits(_that.forceRefresh);case _RefreshEvent() when refresh != null:
return refresh();case _UpdateSearchQueryEvent() when updateSearchQuery != null:
return updateSearchQuery(_that.query);case _UpdateHabitTypeFilterEvent() when updateHabitTypeFilter != null:
return updateHabitTypeFilter(_that.typeFilter);case _UpdateCategoryFilterEvent() when updateCategoryFilter != null:
return updateCategoryFilter(_that.category);case _ChangeSortFieldEvent() when changeSortField != null:
return changeSortField(_that.sortField);case _:
  return null;

}
}

}

/// @nodoc


class _LoadCustomPremadeHabitsEvent implements CustomPremadeHabitListBlocEvent {
  const _LoadCustomPremadeHabitsEvent({this.forceRefresh = false});
  

@JsonKey() final  bool forceRefresh;

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadCustomPremadeHabitsEventCopyWith<_LoadCustomPremadeHabitsEvent> get copyWith => __$LoadCustomPremadeHabitsEventCopyWithImpl<_LoadCustomPremadeHabitsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadCustomPremadeHabitsEvent&&(identical(other.forceRefresh, forceRefresh) || other.forceRefresh == forceRefresh));
}


@override
int get hashCode => Object.hash(runtimeType,forceRefresh);

@override
String toString() {
  return 'CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits(forceRefresh: $forceRefresh)';
}


}

/// @nodoc
abstract mixin class _$LoadCustomPremadeHabitsEventCopyWith<$Res> implements $CustomPremadeHabitListBlocEventCopyWith<$Res> {
  factory _$LoadCustomPremadeHabitsEventCopyWith(_LoadCustomPremadeHabitsEvent value, $Res Function(_LoadCustomPremadeHabitsEvent) _then) = __$LoadCustomPremadeHabitsEventCopyWithImpl;
@useResult
$Res call({
 bool forceRefresh
});




}
/// @nodoc
class __$LoadCustomPremadeHabitsEventCopyWithImpl<$Res>
    implements _$LoadCustomPremadeHabitsEventCopyWith<$Res> {
  __$LoadCustomPremadeHabitsEventCopyWithImpl(this._self, this._then);

  final _LoadCustomPremadeHabitsEvent _self;
  final $Res Function(_LoadCustomPremadeHabitsEvent) _then;

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? forceRefresh = null,}) {
  return _then(_LoadCustomPremadeHabitsEvent(
forceRefresh: null == forceRefresh ? _self.forceRefresh : forceRefresh // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _RefreshEvent implements CustomPremadeHabitListBlocEvent {
  const _RefreshEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomPremadeHabitListBlocEvent.refresh()';
}


}




/// @nodoc


class _UpdateSearchQueryEvent implements CustomPremadeHabitListBlocEvent {
  const _UpdateSearchQueryEvent(this.query);
  

 final  String query;

/// Create a copy of CustomPremadeHabitListBlocEvent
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
  return 'CustomPremadeHabitListBlocEvent.updateSearchQuery(query: $query)';
}


}

/// @nodoc
abstract mixin class _$UpdateSearchQueryEventCopyWith<$Res> implements $CustomPremadeHabitListBlocEventCopyWith<$Res> {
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

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_UpdateSearchQueryEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateHabitTypeFilterEvent implements CustomPremadeHabitListBlocEvent {
  const _UpdateHabitTypeFilterEvent(this.typeFilter);
  

 final  PremadeHabitTypeFilter typeFilter;

/// Create a copy of CustomPremadeHabitListBlocEvent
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
  return 'CustomPremadeHabitListBlocEvent.updateHabitTypeFilter(typeFilter: $typeFilter)';
}


}

/// @nodoc
abstract mixin class _$UpdateHabitTypeFilterEventCopyWith<$Res> implements $CustomPremadeHabitListBlocEventCopyWith<$Res> {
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

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? typeFilter = null,}) {
  return _then(_UpdateHabitTypeFilterEvent(
null == typeFilter ? _self.typeFilter : typeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,
  ));
}


}

/// @nodoc


class _UpdateCategoryFilterEvent implements CustomPremadeHabitListBlocEvent {
  const _UpdateCategoryFilterEvent(this.category);
  

 final  HabitCategoryType? category;

/// Create a copy of CustomPremadeHabitListBlocEvent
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
  return 'CustomPremadeHabitListBlocEvent.updateCategoryFilter(category: $category)';
}


}

/// @nodoc
abstract mixin class _$UpdateCategoryFilterEventCopyWith<$Res> implements $CustomPremadeHabitListBlocEventCopyWith<$Res> {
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

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(_UpdateCategoryFilterEvent(
freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,
  ));
}


}

/// @nodoc


class _ChangeSortFieldEvent implements CustomPremadeHabitListBlocEvent {
  const _ChangeSortFieldEvent(this.sortField);
  

 final  PremadeHabitSortField sortField;

/// Create a copy of CustomPremadeHabitListBlocEvent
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
  return 'CustomPremadeHabitListBlocEvent.changeSortField(sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$ChangeSortFieldEventCopyWith<$Res> implements $CustomPremadeHabitListBlocEventCopyWith<$Res> {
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

/// Create a copy of CustomPremadeHabitListBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortField = null,}) {
  return _then(_ChangeSortFieldEvent(
null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}


}

/// @nodoc
mixin _$CustomPremadeHabitListBlocState {

 CustomPremadeHabitListBlocStatus get blocStatus; List<CustomPremadeHabitDto> get customHabits; List<CustomPremadeHabitDto> get filteredHabits; String get searchQuery; Map<String, Habit?> get existingHabitsMap; PremadeHabitTypeFilter get habitTypeFilter; HabitCategoryType? get selectedCategory; PremadeHabitSortField get sortField;
/// Create a copy of CustomPremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomPremadeHabitListBlocStateCopyWith<CustomPremadeHabitListBlocState> get copyWith => _$CustomPremadeHabitListBlocStateCopyWithImpl<CustomPremadeHabitListBlocState>(this as CustomPremadeHabitListBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomPremadeHabitListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.customHabits, customHabits)&&const DeepCollectionEquality().equals(other.filteredHabits, filteredHabits)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other.existingHabitsMap, existingHabitsMap)&&(identical(other.habitTypeFilter, habitTypeFilter) || other.habitTypeFilter == habitTypeFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(customHabits),const DeepCollectionEquality().hash(filteredHabits),searchQuery,const DeepCollectionEquality().hash(existingHabitsMap),habitTypeFilter,selectedCategory,sortField);

@override
String toString() {
  return 'CustomPremadeHabitListBlocState(blocStatus: $blocStatus, customHabits: $customHabits, filteredHabits: $filteredHabits, searchQuery: $searchQuery, existingHabitsMap: $existingHabitsMap, habitTypeFilter: $habitTypeFilter, selectedCategory: $selectedCategory, sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class $CustomPremadeHabitListBlocStateCopyWith<$Res>  {
  factory $CustomPremadeHabitListBlocStateCopyWith(CustomPremadeHabitListBlocState value, $Res Function(CustomPremadeHabitListBlocState) _then) = _$CustomPremadeHabitListBlocStateCopyWithImpl;
@useResult
$Res call({
 CustomPremadeHabitListBlocStatus blocStatus, List<CustomPremadeHabitDto> customHabits, List<CustomPremadeHabitDto> filteredHabits, String searchQuery, Map<String, Habit?> existingHabitsMap, PremadeHabitTypeFilter habitTypeFilter, HabitCategoryType? selectedCategory, PremadeHabitSortField sortField
});




}
/// @nodoc
class _$CustomPremadeHabitListBlocStateCopyWithImpl<$Res>
    implements $CustomPremadeHabitListBlocStateCopyWith<$Res> {
  _$CustomPremadeHabitListBlocStateCopyWithImpl(this._self, this._then);

  final CustomPremadeHabitListBlocState _self;
  final $Res Function(CustomPremadeHabitListBlocState) _then;

/// Create a copy of CustomPremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? customHabits = null,Object? filteredHabits = null,Object? searchQuery = null,Object? existingHabitsMap = null,Object? habitTypeFilter = null,Object? selectedCategory = freezed,Object? sortField = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitListBlocStatus,customHabits: null == customHabits ? _self.customHabits : customHabits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,filteredHabits: null == filteredHabits ? _self.filteredHabits : filteredHabits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingHabitsMap: null == existingHabitsMap ? _self.existingHabitsMap : existingHabitsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Habit?>,habitTypeFilter: null == habitTypeFilter ? _self.habitTypeFilter : habitTypeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomPremadeHabitListBlocState].
extension CustomPremadeHabitListBlocStatePatterns on CustomPremadeHabitListBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomPremadeHabitListBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomPremadeHabitListBlocState value)  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomPremadeHabitListBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CustomPremadeHabitListBlocStatus blocStatus,  List<CustomPremadeHabitDto> customHabits,  List<CustomPremadeHabitDto> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState() when $default != null:
return $default(_that.blocStatus,_that.customHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CustomPremadeHabitListBlocStatus blocStatus,  List<CustomPremadeHabitDto> customHabits,  List<CustomPremadeHabitDto> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState():
return $default(_that.blocStatus,_that.customHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CustomPremadeHabitListBlocStatus blocStatus,  List<CustomPremadeHabitDto> customHabits,  List<CustomPremadeHabitDto> filteredHabits,  String searchQuery,  Map<String, Habit?> existingHabitsMap,  PremadeHabitTypeFilter habitTypeFilter,  HabitCategoryType? selectedCategory,  PremadeHabitSortField sortField)?  $default,) {final _that = this;
switch (_that) {
case _CustomPremadeHabitListBlocState() when $default != null:
return $default(_that.blocStatus,_that.customHabits,_that.filteredHabits,_that.searchQuery,_that.existingHabitsMap,_that.habitTypeFilter,_that.selectedCategory,_that.sortField);case _:
  return null;

}
}

}

/// @nodoc


class _CustomPremadeHabitListBlocState implements CustomPremadeHabitListBlocState {
  const _CustomPremadeHabitListBlocState({this.blocStatus = CustomPremadeHabitListBlocStatus.loading, final  List<CustomPremadeHabitDto> customHabits = const [], final  List<CustomPremadeHabitDto> filteredHabits = const [], this.searchQuery = '', final  Map<String, Habit?> existingHabitsMap = const {}, this.habitTypeFilter = PremadeHabitTypeFilter.all, this.selectedCategory, this.sortField = PremadeHabitSortField.popularity}): _customHabits = customHabits,_filteredHabits = filteredHabits,_existingHabitsMap = existingHabitsMap;
  

@override@JsonKey() final  CustomPremadeHabitListBlocStatus blocStatus;
 final  List<CustomPremadeHabitDto> _customHabits;
@override@JsonKey() List<CustomPremadeHabitDto> get customHabits {
  if (_customHabits is EqualUnmodifiableListView) return _customHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customHabits);
}

 final  List<CustomPremadeHabitDto> _filteredHabits;
@override@JsonKey() List<CustomPremadeHabitDto> get filteredHabits {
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

/// Create a copy of CustomPremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomPremadeHabitListBlocStateCopyWith<_CustomPremadeHabitListBlocState> get copyWith => __$CustomPremadeHabitListBlocStateCopyWithImpl<_CustomPremadeHabitListBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomPremadeHabitListBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._customHabits, _customHabits)&&const DeepCollectionEquality().equals(other._filteredHabits, _filteredHabits)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other._existingHabitsMap, _existingHabitsMap)&&(identical(other.habitTypeFilter, habitTypeFilter) || other.habitTypeFilter == habitTypeFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.sortField, sortField) || other.sortField == sortField));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_customHabits),const DeepCollectionEquality().hash(_filteredHabits),searchQuery,const DeepCollectionEquality().hash(_existingHabitsMap),habitTypeFilter,selectedCategory,sortField);

@override
String toString() {
  return 'CustomPremadeHabitListBlocState(blocStatus: $blocStatus, customHabits: $customHabits, filteredHabits: $filteredHabits, searchQuery: $searchQuery, existingHabitsMap: $existingHabitsMap, habitTypeFilter: $habitTypeFilter, selectedCategory: $selectedCategory, sortField: $sortField)';
}


}

/// @nodoc
abstract mixin class _$CustomPremadeHabitListBlocStateCopyWith<$Res> implements $CustomPremadeHabitListBlocStateCopyWith<$Res> {
  factory _$CustomPremadeHabitListBlocStateCopyWith(_CustomPremadeHabitListBlocState value, $Res Function(_CustomPremadeHabitListBlocState) _then) = __$CustomPremadeHabitListBlocStateCopyWithImpl;
@override @useResult
$Res call({
 CustomPremadeHabitListBlocStatus blocStatus, List<CustomPremadeHabitDto> customHabits, List<CustomPremadeHabitDto> filteredHabits, String searchQuery, Map<String, Habit?> existingHabitsMap, PremadeHabitTypeFilter habitTypeFilter, HabitCategoryType? selectedCategory, PremadeHabitSortField sortField
});




}
/// @nodoc
class __$CustomPremadeHabitListBlocStateCopyWithImpl<$Res>
    implements _$CustomPremadeHabitListBlocStateCopyWith<$Res> {
  __$CustomPremadeHabitListBlocStateCopyWithImpl(this._self, this._then);

  final _CustomPremadeHabitListBlocState _self;
  final $Res Function(_CustomPremadeHabitListBlocState) _then;

/// Create a copy of CustomPremadeHabitListBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? customHabits = null,Object? filteredHabits = null,Object? searchQuery = null,Object? existingHabitsMap = null,Object? habitTypeFilter = null,Object? selectedCategory = freezed,Object? sortField = null,}) {
  return _then(_CustomPremadeHabitListBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as CustomPremadeHabitListBlocStatus,customHabits: null == customHabits ? _self._customHabits : customHabits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,filteredHabits: null == filteredHabits ? _self._filteredHabits : filteredHabits // ignore: cast_nullable_to_non_nullable
as List<CustomPremadeHabitDto>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,existingHabitsMap: null == existingHabitsMap ? _self._existingHabitsMap : existingHabitsMap // ignore: cast_nullable_to_non_nullable
as Map<String, Habit?>,habitTypeFilter: null == habitTypeFilter ? _self.habitTypeFilter : habitTypeFilter // ignore: cast_nullable_to_non_nullable
as PremadeHabitTypeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as HabitCategoryType?,sortField: null == sortField ? _self.sortField : sortField // ignore: cast_nullable_to_non_nullable
as PremadeHabitSortField,
  ));
}


}

// dart format on
