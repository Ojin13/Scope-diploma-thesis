// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'batch_users_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatchUsersRequestDto {

 List<String> get userIds;
/// Create a copy of BatchUsersRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatchUsersRequestDtoCopyWith<BatchUsersRequestDto> get copyWith => _$BatchUsersRequestDtoCopyWithImpl<BatchUsersRequestDto>(this as BatchUsersRequestDto, _$identity);

  /// Serializes this BatchUsersRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatchUsersRequestDto&&const DeepCollectionEquality().equals(other.userIds, userIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(userIds));

@override
String toString() {
  return 'BatchUsersRequestDto(userIds: $userIds)';
}


}

/// @nodoc
abstract mixin class $BatchUsersRequestDtoCopyWith<$Res>  {
  factory $BatchUsersRequestDtoCopyWith(BatchUsersRequestDto value, $Res Function(BatchUsersRequestDto) _then) = _$BatchUsersRequestDtoCopyWithImpl;
@useResult
$Res call({
 List<String> userIds
});




}
/// @nodoc
class _$BatchUsersRequestDtoCopyWithImpl<$Res>
    implements $BatchUsersRequestDtoCopyWith<$Res> {
  _$BatchUsersRequestDtoCopyWithImpl(this._self, this._then);

  final BatchUsersRequestDto _self;
  final $Res Function(BatchUsersRequestDto) _then;

/// Create a copy of BatchUsersRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userIds = null,}) {
  return _then(_self.copyWith(
userIds: null == userIds ? _self.userIds : userIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BatchUsersRequestDto].
extension BatchUsersRequestDtoPatterns on BatchUsersRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatchUsersRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatchUsersRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatchUsersRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _BatchUsersRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatchUsersRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _BatchUsersRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> userIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatchUsersRequestDto() when $default != null:
return $default(_that.userIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> userIds)  $default,) {final _that = this;
switch (_that) {
case _BatchUsersRequestDto():
return $default(_that.userIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> userIds)?  $default,) {final _that = this;
switch (_that) {
case _BatchUsersRequestDto() when $default != null:
return $default(_that.userIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatchUsersRequestDto implements BatchUsersRequestDto {
  const _BatchUsersRequestDto({required final  List<String> userIds}): _userIds = userIds;
  factory _BatchUsersRequestDto.fromJson(Map<String, dynamic> json) => _$BatchUsersRequestDtoFromJson(json);

 final  List<String> _userIds;
@override List<String> get userIds {
  if (_userIds is EqualUnmodifiableListView) return _userIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_userIds);
}


/// Create a copy of BatchUsersRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatchUsersRequestDtoCopyWith<_BatchUsersRequestDto> get copyWith => __$BatchUsersRequestDtoCopyWithImpl<_BatchUsersRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatchUsersRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatchUsersRequestDto&&const DeepCollectionEquality().equals(other._userIds, _userIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_userIds));

@override
String toString() {
  return 'BatchUsersRequestDto(userIds: $userIds)';
}


}

/// @nodoc
abstract mixin class _$BatchUsersRequestDtoCopyWith<$Res> implements $BatchUsersRequestDtoCopyWith<$Res> {
  factory _$BatchUsersRequestDtoCopyWith(_BatchUsersRequestDto value, $Res Function(_BatchUsersRequestDto) _then) = __$BatchUsersRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 List<String> userIds
});




}
/// @nodoc
class __$BatchUsersRequestDtoCopyWithImpl<$Res>
    implements _$BatchUsersRequestDtoCopyWith<$Res> {
  __$BatchUsersRequestDtoCopyWithImpl(this._self, this._then);

  final _BatchUsersRequestDto _self;
  final $Res Function(_BatchUsersRequestDto) _then;

/// Create a copy of BatchUsersRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userIds = null,}) {
  return _then(_BatchUsersRequestDto(
userIds: null == userIds ? _self._userIds : userIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
