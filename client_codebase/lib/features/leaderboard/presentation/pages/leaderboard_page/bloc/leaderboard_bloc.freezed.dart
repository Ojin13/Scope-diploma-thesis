// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaderboardBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent()';
}


}

/// @nodoc
class $LeaderboardBlocEventCopyWith<$Res>  {
$LeaderboardBlocEventCopyWith(LeaderboardBlocEvent _, $Res Function(LeaderboardBlocEvent) __);
}


/// Adds pattern-matching-related methods to [LeaderboardBlocEvent].
extension LeaderboardBlocEventPatterns on LeaderboardBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _NextPage value)?  nextPage,TResult Function( _PreviousPage value)?  previousPage,TResult Function( _JumpToTop value)?  jumpToTop,TResult Function( _JumpToMe value)?  jumpToMe,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _NextPage() when nextPage != null:
return nextPage(_that);case _PreviousPage() when previousPage != null:
return previousPage(_that);case _JumpToTop() when jumpToTop != null:
return jumpToTop(_that);case _JumpToMe() when jumpToMe != null:
return jumpToMe(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _NextPage value)  nextPage,required TResult Function( _PreviousPage value)  previousPage,required TResult Function( _JumpToTop value)  jumpToTop,required TResult Function( _JumpToMe value)  jumpToMe,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _NextPage():
return nextPage(_that);case _PreviousPage():
return previousPage(_that);case _JumpToTop():
return jumpToTop(_that);case _JumpToMe():
return jumpToMe(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _NextPage value)?  nextPage,TResult? Function( _PreviousPage value)?  previousPage,TResult? Function( _JumpToTop value)?  jumpToTop,TResult? Function( _JumpToMe value)?  jumpToMe,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _NextPage() when nextPage != null:
return nextPage(_that);case _PreviousPage() when previousPage != null:
return previousPage(_that);case _JumpToTop() when jumpToTop != null:
return jumpToTop(_that);case _JumpToMe() when jumpToMe != null:
return jumpToMe(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  nextPage,TResult Function()?  previousPage,TResult Function()?  jumpToTop,TResult Function()?  jumpToMe,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _NextPage() when nextPage != null:
return nextPage();case _PreviousPage() when previousPage != null:
return previousPage();case _JumpToTop() when jumpToTop != null:
return jumpToTop();case _JumpToMe() when jumpToMe != null:
return jumpToMe();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  nextPage,required TResult Function()  previousPage,required TResult Function()  jumpToTop,required TResult Function()  jumpToMe,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _NextPage():
return nextPage();case _PreviousPage():
return previousPage();case _JumpToTop():
return jumpToTop();case _JumpToMe():
return jumpToMe();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  nextPage,TResult? Function()?  previousPage,TResult? Function()?  jumpToTop,TResult? Function()?  jumpToMe,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _NextPage() when nextPage != null:
return nextPage();case _PreviousPage() when previousPage != null:
return previousPage();case _JumpToTop() when jumpToTop != null:
return jumpToTop();case _JumpToMe() when jumpToMe != null:
return jumpToMe();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements LeaderboardBlocEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent.started()';
}


}




/// @nodoc


class _NextPage implements LeaderboardBlocEvent {
  const _NextPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent.nextPage()';
}


}




/// @nodoc


class _PreviousPage implements LeaderboardBlocEvent {
  const _PreviousPage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent.previousPage()';
}


}




/// @nodoc


class _JumpToTop implements LeaderboardBlocEvent {
  const _JumpToTop();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JumpToTop);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent.jumpToTop()';
}


}




/// @nodoc


class _JumpToMe implements LeaderboardBlocEvent {
  const _JumpToMe();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JumpToMe);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LeaderboardBlocEvent.jumpToMe()';
}


}




/// @nodoc
mixin _$LeaderboardBlocState {

 LeaderboardBlocStatus get blocStatus; List<LeaderboardEntry> get entries; int get currentPageOffset; int get totalCount; int? get currentUserRank;
/// Create a copy of LeaderboardBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardBlocStateCopyWith<LeaderboardBlocState> get copyWith => _$LeaderboardBlocStateCopyWithImpl<LeaderboardBlocState>(this as LeaderboardBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.currentPageOffset, currentPageOffset) || other.currentPageOffset == currentPageOffset)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentUserRank, currentUserRank) || other.currentUserRank == currentUserRank));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(entries),currentPageOffset,totalCount,currentUserRank);

@override
String toString() {
  return 'LeaderboardBlocState(blocStatus: $blocStatus, entries: $entries, currentPageOffset: $currentPageOffset, totalCount: $totalCount, currentUserRank: $currentUserRank)';
}


}

/// @nodoc
abstract mixin class $LeaderboardBlocStateCopyWith<$Res>  {
  factory $LeaderboardBlocStateCopyWith(LeaderboardBlocState value, $Res Function(LeaderboardBlocState) _then) = _$LeaderboardBlocStateCopyWithImpl;
@useResult
$Res call({
 LeaderboardBlocStatus blocStatus, List<LeaderboardEntry> entries, int currentPageOffset, int totalCount, int? currentUserRank
});




}
/// @nodoc
class _$LeaderboardBlocStateCopyWithImpl<$Res>
    implements $LeaderboardBlocStateCopyWith<$Res> {
  _$LeaderboardBlocStateCopyWithImpl(this._self, this._then);

  final LeaderboardBlocState _self;
  final $Res Function(LeaderboardBlocState) _then;

/// Create a copy of LeaderboardBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? entries = null,Object? currentPageOffset = null,Object? totalCount = null,Object? currentUserRank = freezed,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as LeaderboardBlocStatus,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,currentPageOffset: null == currentPageOffset ? _self.currentPageOffset : currentPageOffset // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentUserRank: freezed == currentUserRank ? _self.currentUserRank : currentUserRank // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardBlocState].
extension LeaderboardBlocStatePatterns on LeaderboardBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardBlocState value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LeaderboardBlocStatus blocStatus,  List<LeaderboardEntry> entries,  int currentPageOffset,  int totalCount,  int? currentUserRank)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardBlocState() when $default != null:
return $default(_that.blocStatus,_that.entries,_that.currentPageOffset,_that.totalCount,_that.currentUserRank);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LeaderboardBlocStatus blocStatus,  List<LeaderboardEntry> entries,  int currentPageOffset,  int totalCount,  int? currentUserRank)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardBlocState():
return $default(_that.blocStatus,_that.entries,_that.currentPageOffset,_that.totalCount,_that.currentUserRank);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LeaderboardBlocStatus blocStatus,  List<LeaderboardEntry> entries,  int currentPageOffset,  int totalCount,  int? currentUserRank)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardBlocState() when $default != null:
return $default(_that.blocStatus,_that.entries,_that.currentPageOffset,_that.totalCount,_that.currentUserRank);case _:
  return null;

}
}

}

/// @nodoc


class _LeaderboardBlocState extends LeaderboardBlocState {
  const _LeaderboardBlocState({this.blocStatus = LeaderboardBlocStatus.initial, final  List<LeaderboardEntry> entries = const [], this.currentPageOffset = 0, this.totalCount = 0, this.currentUserRank}): _entries = entries,super._();
  

@override@JsonKey() final  LeaderboardBlocStatus blocStatus;
 final  List<LeaderboardEntry> _entries;
@override@JsonKey() List<LeaderboardEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey() final  int currentPageOffset;
@override@JsonKey() final  int totalCount;
@override final  int? currentUserRank;

/// Create a copy of LeaderboardBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardBlocStateCopyWith<_LeaderboardBlocState> get copyWith => __$LeaderboardBlocStateCopyWithImpl<_LeaderboardBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.currentPageOffset, currentPageOffset) || other.currentPageOffset == currentPageOffset)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.currentUserRank, currentUserRank) || other.currentUserRank == currentUserRank));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_entries),currentPageOffset,totalCount,currentUserRank);

@override
String toString() {
  return 'LeaderboardBlocState(blocStatus: $blocStatus, entries: $entries, currentPageOffset: $currentPageOffset, totalCount: $totalCount, currentUserRank: $currentUserRank)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardBlocStateCopyWith<$Res> implements $LeaderboardBlocStateCopyWith<$Res> {
  factory _$LeaderboardBlocStateCopyWith(_LeaderboardBlocState value, $Res Function(_LeaderboardBlocState) _then) = __$LeaderboardBlocStateCopyWithImpl;
@override @useResult
$Res call({
 LeaderboardBlocStatus blocStatus, List<LeaderboardEntry> entries, int currentPageOffset, int totalCount, int? currentUserRank
});




}
/// @nodoc
class __$LeaderboardBlocStateCopyWithImpl<$Res>
    implements _$LeaderboardBlocStateCopyWith<$Res> {
  __$LeaderboardBlocStateCopyWithImpl(this._self, this._then);

  final _LeaderboardBlocState _self;
  final $Res Function(_LeaderboardBlocState) _then;

/// Create a copy of LeaderboardBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? entries = null,Object? currentPageOffset = null,Object? totalCount = null,Object? currentUserRank = freezed,}) {
  return _then(_LeaderboardBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as LeaderboardBlocStatus,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,currentPageOffset: null == currentPageOffset ? _self.currentPageOffset : currentPageOffset // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,currentUserRank: freezed == currentUserRank ? _self.currentUserRank : currentUserRank // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
