// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_page_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LeaderboardPageResult {

 List<LeaderboardEntry> get entries; int get totalCount;
/// Create a copy of LeaderboardPageResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardPageResultCopyWith<LeaderboardPageResult> get copyWith => _$LeaderboardPageResultCopyWithImpl<LeaderboardPageResult>(this as LeaderboardPageResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardPageResult&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),totalCount);

@override
String toString() {
  return 'LeaderboardPageResult(entries: $entries, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class $LeaderboardPageResultCopyWith<$Res>  {
  factory $LeaderboardPageResultCopyWith(LeaderboardPageResult value, $Res Function(LeaderboardPageResult) _then) = _$LeaderboardPageResultCopyWithImpl;
@useResult
$Res call({
 List<LeaderboardEntry> entries, int totalCount
});




}
/// @nodoc
class _$LeaderboardPageResultCopyWithImpl<$Res>
    implements $LeaderboardPageResultCopyWith<$Res> {
  _$LeaderboardPageResultCopyWithImpl(this._self, this._then);

  final LeaderboardPageResult _self;
  final $Res Function(LeaderboardPageResult) _then;

/// Create a copy of LeaderboardPageResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,Object? totalCount = null,}) {
  return _then(_self.copyWith(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardPageResult].
extension LeaderboardPageResultPatterns on LeaderboardPageResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardPageResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardPageResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardPageResult value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardPageResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardPageResult value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardPageResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LeaderboardEntry> entries,  int totalCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardPageResult() when $default != null:
return $default(_that.entries,_that.totalCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LeaderboardEntry> entries,  int totalCount)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardPageResult():
return $default(_that.entries,_that.totalCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LeaderboardEntry> entries,  int totalCount)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardPageResult() when $default != null:
return $default(_that.entries,_that.totalCount);case _:
  return null;

}
}

}

/// @nodoc


class _LeaderboardPageResult implements LeaderboardPageResult {
  const _LeaderboardPageResult({required final  List<LeaderboardEntry> entries, required this.totalCount}): _entries = entries;
  

 final  List<LeaderboardEntry> _entries;
@override List<LeaderboardEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override final  int totalCount;

/// Create a copy of LeaderboardPageResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardPageResultCopyWith<_LeaderboardPageResult> get copyWith => __$LeaderboardPageResultCopyWithImpl<_LeaderboardPageResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardPageResult&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries),totalCount);

@override
String toString() {
  return 'LeaderboardPageResult(entries: $entries, totalCount: $totalCount)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardPageResultCopyWith<$Res> implements $LeaderboardPageResultCopyWith<$Res> {
  factory _$LeaderboardPageResultCopyWith(_LeaderboardPageResult value, $Res Function(_LeaderboardPageResult) _then) = __$LeaderboardPageResultCopyWithImpl;
@override @useResult
$Res call({
 List<LeaderboardEntry> entries, int totalCount
});




}
/// @nodoc
class __$LeaderboardPageResultCopyWithImpl<$Res>
    implements _$LeaderboardPageResultCopyWith<$Res> {
  __$LeaderboardPageResultCopyWithImpl(this._self, this._then);

  final _LeaderboardPageResult _self;
  final $Res Function(_LeaderboardPageResult) _then;

/// Create a copy of LeaderboardPageResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? totalCount = null,}) {
  return _then(_LeaderboardPageResult(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<LeaderboardEntry>,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
