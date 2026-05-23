// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_unlock_percentage_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AchievementUnlockPercentageDto {

 String get achievementDefinitionId; double get unlockPercentage;
/// Create a copy of AchievementUnlockPercentageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementUnlockPercentageDtoCopyWith<AchievementUnlockPercentageDto> get copyWith => _$AchievementUnlockPercentageDtoCopyWithImpl<AchievementUnlockPercentageDto>(this as AchievementUnlockPercentageDto, _$identity);

  /// Serializes this AchievementUnlockPercentageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementUnlockPercentageDto&&(identical(other.achievementDefinitionId, achievementDefinitionId) || other.achievementDefinitionId == achievementDefinitionId)&&(identical(other.unlockPercentage, unlockPercentage) || other.unlockPercentage == unlockPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,achievementDefinitionId,unlockPercentage);

@override
String toString() {
  return 'AchievementUnlockPercentageDto(achievementDefinitionId: $achievementDefinitionId, unlockPercentage: $unlockPercentage)';
}


}

/// @nodoc
abstract mixin class $AchievementUnlockPercentageDtoCopyWith<$Res>  {
  factory $AchievementUnlockPercentageDtoCopyWith(AchievementUnlockPercentageDto value, $Res Function(AchievementUnlockPercentageDto) _then) = _$AchievementUnlockPercentageDtoCopyWithImpl;
@useResult
$Res call({
 String achievementDefinitionId, double unlockPercentage
});




}
/// @nodoc
class _$AchievementUnlockPercentageDtoCopyWithImpl<$Res>
    implements $AchievementUnlockPercentageDtoCopyWith<$Res> {
  _$AchievementUnlockPercentageDtoCopyWithImpl(this._self, this._then);

  final AchievementUnlockPercentageDto _self;
  final $Res Function(AchievementUnlockPercentageDto) _then;

/// Create a copy of AchievementUnlockPercentageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? achievementDefinitionId = null,Object? unlockPercentage = null,}) {
  return _then(_self.copyWith(
achievementDefinitionId: null == achievementDefinitionId ? _self.achievementDefinitionId : achievementDefinitionId // ignore: cast_nullable_to_non_nullable
as String,unlockPercentage: null == unlockPercentage ? _self.unlockPercentage : unlockPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AchievementUnlockPercentageDto].
extension AchievementUnlockPercentageDtoPatterns on AchievementUnlockPercentageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AchievementUnlockPercentageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AchievementUnlockPercentageDto value)  $default,){
final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AchievementUnlockPercentageDto value)?  $default,){
final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String achievementDefinitionId,  double unlockPercentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto() when $default != null:
return $default(_that.achievementDefinitionId,_that.unlockPercentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String achievementDefinitionId,  double unlockPercentage)  $default,) {final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto():
return $default(_that.achievementDefinitionId,_that.unlockPercentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String achievementDefinitionId,  double unlockPercentage)?  $default,) {final _that = this;
switch (_that) {
case _AchievementUnlockPercentageDto() when $default != null:
return $default(_that.achievementDefinitionId,_that.unlockPercentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AchievementUnlockPercentageDto implements AchievementUnlockPercentageDto {
  const _AchievementUnlockPercentageDto({required this.achievementDefinitionId, required this.unlockPercentage});
  factory _AchievementUnlockPercentageDto.fromJson(Map<String, dynamic> json) => _$AchievementUnlockPercentageDtoFromJson(json);

@override final  String achievementDefinitionId;
@override final  double unlockPercentage;

/// Create a copy of AchievementUnlockPercentageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AchievementUnlockPercentageDtoCopyWith<_AchievementUnlockPercentageDto> get copyWith => __$AchievementUnlockPercentageDtoCopyWithImpl<_AchievementUnlockPercentageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AchievementUnlockPercentageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AchievementUnlockPercentageDto&&(identical(other.achievementDefinitionId, achievementDefinitionId) || other.achievementDefinitionId == achievementDefinitionId)&&(identical(other.unlockPercentage, unlockPercentage) || other.unlockPercentage == unlockPercentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,achievementDefinitionId,unlockPercentage);

@override
String toString() {
  return 'AchievementUnlockPercentageDto(achievementDefinitionId: $achievementDefinitionId, unlockPercentage: $unlockPercentage)';
}


}

/// @nodoc
abstract mixin class _$AchievementUnlockPercentageDtoCopyWith<$Res> implements $AchievementUnlockPercentageDtoCopyWith<$Res> {
  factory _$AchievementUnlockPercentageDtoCopyWith(_AchievementUnlockPercentageDto value, $Res Function(_AchievementUnlockPercentageDto) _then) = __$AchievementUnlockPercentageDtoCopyWithImpl;
@override @useResult
$Res call({
 String achievementDefinitionId, double unlockPercentage
});




}
/// @nodoc
class __$AchievementUnlockPercentageDtoCopyWithImpl<$Res>
    implements _$AchievementUnlockPercentageDtoCopyWith<$Res> {
  __$AchievementUnlockPercentageDtoCopyWithImpl(this._self, this._then);

  final _AchievementUnlockPercentageDto _self;
  final $Res Function(_AchievementUnlockPercentageDto) _then;

/// Create a copy of AchievementUnlockPercentageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? achievementDefinitionId = null,Object? unlockPercentage = null,}) {
  return _then(_AchievementUnlockPercentageDto(
achievementDefinitionId: null == achievementDefinitionId ? _self.achievementDefinitionId : achievementDefinitionId // ignore: cast_nullable_to_non_nullable
as String,unlockPercentage: null == unlockPercentage ? _self.unlockPercentage : unlockPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
