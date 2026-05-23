// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'whats_new_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WhatsNewResponseDto {

 List<WhatsNewItemDto> get items;
/// Create a copy of WhatsNewResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WhatsNewResponseDtoCopyWith<WhatsNewResponseDto> get copyWith => _$WhatsNewResponseDtoCopyWithImpl<WhatsNewResponseDto>(this as WhatsNewResponseDto, _$identity);

  /// Serializes this WhatsNewResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WhatsNewResponseDto&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'WhatsNewResponseDto(items: $items)';
}


}

/// @nodoc
abstract mixin class $WhatsNewResponseDtoCopyWith<$Res>  {
  factory $WhatsNewResponseDtoCopyWith(WhatsNewResponseDto value, $Res Function(WhatsNewResponseDto) _then) = _$WhatsNewResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<WhatsNewItemDto> items
});




}
/// @nodoc
class _$WhatsNewResponseDtoCopyWithImpl<$Res>
    implements $WhatsNewResponseDtoCopyWith<$Res> {
  _$WhatsNewResponseDtoCopyWithImpl(this._self, this._then);

  final WhatsNewResponseDto _self;
  final $Res Function(WhatsNewResponseDto) _then;

/// Create a copy of WhatsNewResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WhatsNewItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [WhatsNewResponseDto].
extension WhatsNewResponseDtoPatterns on WhatsNewResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WhatsNewResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WhatsNewResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WhatsNewResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _WhatsNewResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WhatsNewResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _WhatsNewResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WhatsNewItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WhatsNewResponseDto() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WhatsNewItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _WhatsNewResponseDto():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WhatsNewItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _WhatsNewResponseDto() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WhatsNewResponseDto implements WhatsNewResponseDto {
  const _WhatsNewResponseDto({required final  List<WhatsNewItemDto> items}): _items = items;
  factory _WhatsNewResponseDto.fromJson(Map<String, dynamic> json) => _$WhatsNewResponseDtoFromJson(json);

 final  List<WhatsNewItemDto> _items;
@override List<WhatsNewItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of WhatsNewResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WhatsNewResponseDtoCopyWith<_WhatsNewResponseDto> get copyWith => __$WhatsNewResponseDtoCopyWithImpl<_WhatsNewResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WhatsNewResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WhatsNewResponseDto&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'WhatsNewResponseDto(items: $items)';
}


}

/// @nodoc
abstract mixin class _$WhatsNewResponseDtoCopyWith<$Res> implements $WhatsNewResponseDtoCopyWith<$Res> {
  factory _$WhatsNewResponseDtoCopyWith(_WhatsNewResponseDto value, $Res Function(_WhatsNewResponseDto) _then) = __$WhatsNewResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<WhatsNewItemDto> items
});




}
/// @nodoc
class __$WhatsNewResponseDtoCopyWithImpl<$Res>
    implements _$WhatsNewResponseDtoCopyWith<$Res> {
  __$WhatsNewResponseDtoCopyWithImpl(this._self, this._then);

  final _WhatsNewResponseDto _self;
  final $Res Function(_WhatsNewResponseDto) _then;

/// Create a copy of WhatsNewResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_WhatsNewResponseDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WhatsNewItemDto>,
  ));
}


}

// dart format on
