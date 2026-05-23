// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit_timeline_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HabitTimelineBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimelineBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimelineBlocEvent()';
}


}

/// @nodoc
class $HabitTimelineBlocEventCopyWith<$Res>  {
$HabitTimelineBlocEventCopyWith(HabitTimelineBlocEvent _, $Res Function(HabitTimelineBlocEvent) __);
}


/// Adds pattern-matching-related methods to [HabitTimelineBlocEvent].
extension HabitTimelineBlocEventPatterns on HabitTimelineBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchHabitsEvent value)?  watchHabits,TResult Function( _SearchHabitsEvent value)?  searchHabits,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchHabitsEvent() when watchHabits != null:
return watchHabits(_that);case _SearchHabitsEvent() when searchHabits != null:
return searchHabits(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchHabitsEvent value)  watchHabits,required TResult Function( _SearchHabitsEvent value)  searchHabits,}){
final _that = this;
switch (_that) {
case _WatchHabitsEvent():
return watchHabits(_that);case _SearchHabitsEvent():
return searchHabits(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchHabitsEvent value)?  watchHabits,TResult? Function( _SearchHabitsEvent value)?  searchHabits,}){
final _that = this;
switch (_that) {
case _WatchHabitsEvent() when watchHabits != null:
return watchHabits(_that);case _SearchHabitsEvent() when searchHabits != null:
return searchHabits(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchHabits,TResult Function( String query)?  searchHabits,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchHabitsEvent() when watchHabits != null:
return watchHabits();case _SearchHabitsEvent() when searchHabits != null:
return searchHabits(_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchHabits,required TResult Function( String query)  searchHabits,}) {final _that = this;
switch (_that) {
case _WatchHabitsEvent():
return watchHabits();case _SearchHabitsEvent():
return searchHabits(_that.query);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchHabits,TResult? Function( String query)?  searchHabits,}) {final _that = this;
switch (_that) {
case _WatchHabitsEvent() when watchHabits != null:
return watchHabits();case _SearchHabitsEvent() when searchHabits != null:
return searchHabits(_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _WatchHabitsEvent implements HabitTimelineBlocEvent {
  const _WatchHabitsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchHabitsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HabitTimelineBlocEvent.watchHabits()';
}


}




/// @nodoc


class _SearchHabitsEvent implements HabitTimelineBlocEvent {
  const _SearchHabitsEvent(this.query);
  

 final  String query;

/// Create a copy of HabitTimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHabitsEventCopyWith<_SearchHabitsEvent> get copyWith => __$SearchHabitsEventCopyWithImpl<_SearchHabitsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHabitsEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'HabitTimelineBlocEvent.searchHabits(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchHabitsEventCopyWith<$Res> implements $HabitTimelineBlocEventCopyWith<$Res> {
  factory _$SearchHabitsEventCopyWith(_SearchHabitsEvent value, $Res Function(_SearchHabitsEvent) _then) = __$SearchHabitsEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchHabitsEventCopyWithImpl<$Res>
    implements _$SearchHabitsEventCopyWith<$Res> {
  __$SearchHabitsEventCopyWithImpl(this._self, this._then);

  final _SearchHabitsEvent _self;
  final $Res Function(_SearchHabitsEvent) _then;

/// Create a copy of HabitTimelineBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchHabitsEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HabitTimelineBlocState {

 List<HabitWithStatus> get habitsForDate; List<HabitWithStatus> get searchResults; String get searchQuery; List<Habit> get allHabits; HabitTimelineBlocStatus get blocStatus;
/// Create a copy of HabitTimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitTimelineBlocStateCopyWith<HabitTimelineBlocState> get copyWith => _$HabitTimelineBlocStateCopyWithImpl<HabitTimelineBlocState>(this as HabitTimelineBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitTimelineBlocState&&const DeepCollectionEquality().equals(other.habitsForDate, habitsForDate)&&const DeepCollectionEquality().equals(other.searchResults, searchResults)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other.allHabits, allHabits)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(habitsForDate),const DeepCollectionEquality().hash(searchResults),searchQuery,const DeepCollectionEquality().hash(allHabits),blocStatus);

@override
String toString() {
  return 'HabitTimelineBlocState(habitsForDate: $habitsForDate, searchResults: $searchResults, searchQuery: $searchQuery, allHabits: $allHabits, blocStatus: $blocStatus)';
}


}

/// @nodoc
abstract mixin class $HabitTimelineBlocStateCopyWith<$Res>  {
  factory $HabitTimelineBlocStateCopyWith(HabitTimelineBlocState value, $Res Function(HabitTimelineBlocState) _then) = _$HabitTimelineBlocStateCopyWithImpl;
@useResult
$Res call({
 List<HabitWithStatus> habitsForDate, List<HabitWithStatus> searchResults, String searchQuery, List<Habit> allHabits, HabitTimelineBlocStatus blocStatus
});




}
/// @nodoc
class _$HabitTimelineBlocStateCopyWithImpl<$Res>
    implements $HabitTimelineBlocStateCopyWith<$Res> {
  _$HabitTimelineBlocStateCopyWithImpl(this._self, this._then);

  final HabitTimelineBlocState _self;
  final $Res Function(HabitTimelineBlocState) _then;

/// Create a copy of HabitTimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? habitsForDate = null,Object? searchResults = null,Object? searchQuery = null,Object? allHabits = null,Object? blocStatus = null,}) {
  return _then(_self.copyWith(
habitsForDate: null == habitsForDate ? _self.habitsForDate : habitsForDate // ignore: cast_nullable_to_non_nullable
as List<HabitWithStatus>,searchResults: null == searchResults ? _self.searchResults : searchResults // ignore: cast_nullable_to_non_nullable
as List<HabitWithStatus>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,allHabits: null == allHabits ? _self.allHabits : allHabits // ignore: cast_nullable_to_non_nullable
as List<Habit>,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitTimelineBlocStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [HabitTimelineBlocState].
extension HabitTimelineBlocStatePatterns on HabitTimelineBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HabitTimelineBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HabitTimelineBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HabitTimelineBlocState value)  $default,){
final _that = this;
switch (_that) {
case _HabitTimelineBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HabitTimelineBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _HabitTimelineBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HabitWithStatus> habitsForDate,  List<HabitWithStatus> searchResults,  String searchQuery,  List<Habit> allHabits,  HabitTimelineBlocStatus blocStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HabitTimelineBlocState() when $default != null:
return $default(_that.habitsForDate,_that.searchResults,_that.searchQuery,_that.allHabits,_that.blocStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HabitWithStatus> habitsForDate,  List<HabitWithStatus> searchResults,  String searchQuery,  List<Habit> allHabits,  HabitTimelineBlocStatus blocStatus)  $default,) {final _that = this;
switch (_that) {
case _HabitTimelineBlocState():
return $default(_that.habitsForDate,_that.searchResults,_that.searchQuery,_that.allHabits,_that.blocStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HabitWithStatus> habitsForDate,  List<HabitWithStatus> searchResults,  String searchQuery,  List<Habit> allHabits,  HabitTimelineBlocStatus blocStatus)?  $default,) {final _that = this;
switch (_that) {
case _HabitTimelineBlocState() when $default != null:
return $default(_that.habitsForDate,_that.searchResults,_that.searchQuery,_that.allHabits,_that.blocStatus);case _:
  return null;

}
}

}

/// @nodoc


class _HabitTimelineBlocState implements HabitTimelineBlocState {
  const _HabitTimelineBlocState({final  List<HabitWithStatus> habitsForDate = const [], final  List<HabitWithStatus> searchResults = const [], this.searchQuery = '', final  List<Habit> allHabits = const [], this.blocStatus = HabitTimelineBlocStatus.loading}): _habitsForDate = habitsForDate,_searchResults = searchResults,_allHabits = allHabits;
  

 final  List<HabitWithStatus> _habitsForDate;
@override@JsonKey() List<HabitWithStatus> get habitsForDate {
  if (_habitsForDate is EqualUnmodifiableListView) return _habitsForDate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habitsForDate);
}

 final  List<HabitWithStatus> _searchResults;
@override@JsonKey() List<HabitWithStatus> get searchResults {
  if (_searchResults is EqualUnmodifiableListView) return _searchResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchResults);
}

@override@JsonKey() final  String searchQuery;
 final  List<Habit> _allHabits;
@override@JsonKey() List<Habit> get allHabits {
  if (_allHabits is EqualUnmodifiableListView) return _allHabits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allHabits);
}

@override@JsonKey() final  HabitTimelineBlocStatus blocStatus;

/// Create a copy of HabitTimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitTimelineBlocStateCopyWith<_HabitTimelineBlocState> get copyWith => __$HabitTimelineBlocStateCopyWithImpl<_HabitTimelineBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HabitTimelineBlocState&&const DeepCollectionEquality().equals(other._habitsForDate, _habitsForDate)&&const DeepCollectionEquality().equals(other._searchResults, _searchResults)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other._allHabits, _allHabits)&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_habitsForDate),const DeepCollectionEquality().hash(_searchResults),searchQuery,const DeepCollectionEquality().hash(_allHabits),blocStatus);

@override
String toString() {
  return 'HabitTimelineBlocState(habitsForDate: $habitsForDate, searchResults: $searchResults, searchQuery: $searchQuery, allHabits: $allHabits, blocStatus: $blocStatus)';
}


}

/// @nodoc
abstract mixin class _$HabitTimelineBlocStateCopyWith<$Res> implements $HabitTimelineBlocStateCopyWith<$Res> {
  factory _$HabitTimelineBlocStateCopyWith(_HabitTimelineBlocState value, $Res Function(_HabitTimelineBlocState) _then) = __$HabitTimelineBlocStateCopyWithImpl;
@override @useResult
$Res call({
 List<HabitWithStatus> habitsForDate, List<HabitWithStatus> searchResults, String searchQuery, List<Habit> allHabits, HabitTimelineBlocStatus blocStatus
});




}
/// @nodoc
class __$HabitTimelineBlocStateCopyWithImpl<$Res>
    implements _$HabitTimelineBlocStateCopyWith<$Res> {
  __$HabitTimelineBlocStateCopyWithImpl(this._self, this._then);

  final _HabitTimelineBlocState _self;
  final $Res Function(_HabitTimelineBlocState) _then;

/// Create a copy of HabitTimelineBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? habitsForDate = null,Object? searchResults = null,Object? searchQuery = null,Object? allHabits = null,Object? blocStatus = null,}) {
  return _then(_HabitTimelineBlocState(
habitsForDate: null == habitsForDate ? _self._habitsForDate : habitsForDate // ignore: cast_nullable_to_non_nullable
as List<HabitWithStatus>,searchResults: null == searchResults ? _self._searchResults : searchResults // ignore: cast_nullable_to_non_nullable
as List<HabitWithStatus>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,allHabits: null == allHabits ? _self._allHabits : allHabits // ignore: cast_nullable_to_non_nullable
as List<Habit>,blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as HabitTimelineBlocStatus,
  ));
}


}

// dart format on
