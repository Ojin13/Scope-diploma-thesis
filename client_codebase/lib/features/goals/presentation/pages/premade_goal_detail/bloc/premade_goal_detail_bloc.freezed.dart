// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_goal_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeGoalDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PremadeGoalDetailBlocEvent()';
}


}

/// @nodoc
class $PremadeGoalDetailBlocEventCopyWith<$Res>  {
$PremadeGoalDetailBlocEventCopyWith(PremadeGoalDetailBlocEvent _, $Res Function(PremadeGoalDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [PremadeGoalDetailBlocEvent].
extension PremadeGoalDetailBlocEventPatterns on PremadeGoalDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadPremadeGoal value)?  loadPremadeGoal,TResult Function( _CloneGoal value)?  cloneGoal,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadPremadeGoal() when loadPremadeGoal != null:
return loadPremadeGoal(_that);case _CloneGoal() when cloneGoal != null:
return cloneGoal(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadPremadeGoal value)  loadPremadeGoal,required TResult Function( _CloneGoal value)  cloneGoal,}){
final _that = this;
switch (_that) {
case _LoadPremadeGoal():
return loadPremadeGoal(_that);case _CloneGoal():
return cloneGoal(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadPremadeGoal value)?  loadPremadeGoal,TResult? Function( _CloneGoal value)?  cloneGoal,}){
final _that = this;
switch (_that) {
case _LoadPremadeGoal() when loadPremadeGoal != null:
return loadPremadeGoal(_that);case _CloneGoal() when cloneGoal != null:
return cloneGoal(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String premadeGoalId)?  loadPremadeGoal,TResult Function( ClonePremadeGoalDto dto)?  cloneGoal,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadPremadeGoal() when loadPremadeGoal != null:
return loadPremadeGoal(_that.premadeGoalId);case _CloneGoal() when cloneGoal != null:
return cloneGoal(_that.dto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String premadeGoalId)  loadPremadeGoal,required TResult Function( ClonePremadeGoalDto dto)  cloneGoal,}) {final _that = this;
switch (_that) {
case _LoadPremadeGoal():
return loadPremadeGoal(_that.premadeGoalId);case _CloneGoal():
return cloneGoal(_that.dto);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String premadeGoalId)?  loadPremadeGoal,TResult? Function( ClonePremadeGoalDto dto)?  cloneGoal,}) {final _that = this;
switch (_that) {
case _LoadPremadeGoal() when loadPremadeGoal != null:
return loadPremadeGoal(_that.premadeGoalId);case _CloneGoal() when cloneGoal != null:
return cloneGoal(_that.dto);case _:
  return null;

}
}

}

/// @nodoc


class _LoadPremadeGoal implements PremadeGoalDetailBlocEvent {
  const _LoadPremadeGoal(this.premadeGoalId);
  

 final  String premadeGoalId;

/// Create a copy of PremadeGoalDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadPremadeGoalCopyWith<_LoadPremadeGoal> get copyWith => __$LoadPremadeGoalCopyWithImpl<_LoadPremadeGoal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPremadeGoal&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,premadeGoalId);

@override
String toString() {
  return 'PremadeGoalDetailBlocEvent.loadPremadeGoal(premadeGoalId: $premadeGoalId)';
}


}

/// @nodoc
abstract mixin class _$LoadPremadeGoalCopyWith<$Res> implements $PremadeGoalDetailBlocEventCopyWith<$Res> {
  factory _$LoadPremadeGoalCopyWith(_LoadPremadeGoal value, $Res Function(_LoadPremadeGoal) _then) = __$LoadPremadeGoalCopyWithImpl;
@useResult
$Res call({
 String premadeGoalId
});




}
/// @nodoc
class __$LoadPremadeGoalCopyWithImpl<$Res>
    implements _$LoadPremadeGoalCopyWith<$Res> {
  __$LoadPremadeGoalCopyWithImpl(this._self, this._then);

  final _LoadPremadeGoal _self;
  final $Res Function(_LoadPremadeGoal) _then;

/// Create a copy of PremadeGoalDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeGoalId = null,}) {
  return _then(_LoadPremadeGoal(
null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CloneGoal implements PremadeGoalDetailBlocEvent {
  const _CloneGoal(this.dto);
  

 final  ClonePremadeGoalDto dto;

/// Create a copy of PremadeGoalDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CloneGoalCopyWith<_CloneGoal> get copyWith => __$CloneGoalCopyWithImpl<_CloneGoal>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CloneGoal&&(identical(other.dto, dto) || other.dto == dto));
}


@override
int get hashCode => Object.hash(runtimeType,dto);

@override
String toString() {
  return 'PremadeGoalDetailBlocEvent.cloneGoal(dto: $dto)';
}


}

/// @nodoc
abstract mixin class _$CloneGoalCopyWith<$Res> implements $PremadeGoalDetailBlocEventCopyWith<$Res> {
  factory _$CloneGoalCopyWith(_CloneGoal value, $Res Function(_CloneGoal) _then) = __$CloneGoalCopyWithImpl;
@useResult
$Res call({
 ClonePremadeGoalDto dto
});




}
/// @nodoc
class __$CloneGoalCopyWithImpl<$Res>
    implements _$CloneGoalCopyWith<$Res> {
  __$CloneGoalCopyWithImpl(this._self, this._then);

  final _CloneGoal _self;
  final $Res Function(_CloneGoal) _then;

/// Create a copy of PremadeGoalDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dto = null,}) {
  return _then(_CloneGoal(
null == dto ? _self.dto : dto // ignore: cast_nullable_to_non_nullable
as ClonePremadeGoalDto,
  ));
}


}

/// @nodoc
mixin _$PremadeGoalDetailBlocState {

 PremadeGoalDetailBlocStatus get status; PremadeGoal? get premadeGoal; Goal? get existingGoal; String? get createdGoalId;
/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalDetailBlocStateCopyWith<PremadeGoalDetailBlocState> get copyWith => _$PremadeGoalDetailBlocStateCopyWithImpl<PremadeGoalDetailBlocState>(this as PremadeGoalDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.premadeGoal, premadeGoal) || other.premadeGoal == premadeGoal)&&(identical(other.existingGoal, existingGoal) || other.existingGoal == existingGoal)&&(identical(other.createdGoalId, createdGoalId) || other.createdGoalId == createdGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,status,premadeGoal,existingGoal,createdGoalId);

@override
String toString() {
  return 'PremadeGoalDetailBlocState(status: $status, premadeGoal: $premadeGoal, existingGoal: $existingGoal, createdGoalId: $createdGoalId)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalDetailBlocStateCopyWith<$Res>  {
  factory $PremadeGoalDetailBlocStateCopyWith(PremadeGoalDetailBlocState value, $Res Function(PremadeGoalDetailBlocState) _then) = _$PremadeGoalDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 PremadeGoalDetailBlocStatus status, PremadeGoal? premadeGoal, Goal? existingGoal, String? createdGoalId
});


$PremadeGoalCopyWith<$Res>? get premadeGoal;$GoalCopyWith<$Res>? get existingGoal;

}
/// @nodoc
class _$PremadeGoalDetailBlocStateCopyWithImpl<$Res>
    implements $PremadeGoalDetailBlocStateCopyWith<$Res> {
  _$PremadeGoalDetailBlocStateCopyWithImpl(this._self, this._then);

  final PremadeGoalDetailBlocState _self;
  final $Res Function(PremadeGoalDetailBlocState) _then;

/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? premadeGoal = freezed,Object? existingGoal = freezed,Object? createdGoalId = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PremadeGoalDetailBlocStatus,premadeGoal: freezed == premadeGoal ? _self.premadeGoal : premadeGoal // ignore: cast_nullable_to_non_nullable
as PremadeGoal?,existingGoal: freezed == existingGoal ? _self.existingGoal : existingGoal // ignore: cast_nullable_to_non_nullable
as Goal?,createdGoalId: freezed == createdGoalId ? _self.createdGoalId : createdGoalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeGoalCopyWith<$Res>? get premadeGoal {
    if (_self.premadeGoal == null) {
    return null;
  }

  return $PremadeGoalCopyWith<$Res>(_self.premadeGoal!, (value) {
    return _then(_self.copyWith(premadeGoal: value));
  });
}/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get existingGoal {
    if (_self.existingGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.existingGoal!, (value) {
    return _then(_self.copyWith(existingGoal: value));
  });
}
}


/// Adds pattern-matching-related methods to [PremadeGoalDetailBlocState].
extension PremadeGoalDetailBlocStatePatterns on PremadeGoalDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeGoalDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeGoalDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeGoalDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PremadeGoalDetailBlocStatus status,  PremadeGoal? premadeGoal,  Goal? existingGoal,  String? createdGoalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState() when $default != null:
return $default(_that.status,_that.premadeGoal,_that.existingGoal,_that.createdGoalId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PremadeGoalDetailBlocStatus status,  PremadeGoal? premadeGoal,  Goal? existingGoal,  String? createdGoalId)  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState():
return $default(_that.status,_that.premadeGoal,_that.existingGoal,_that.createdGoalId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PremadeGoalDetailBlocStatus status,  PremadeGoal? premadeGoal,  Goal? existingGoal,  String? createdGoalId)?  $default,) {final _that = this;
switch (_that) {
case _PremadeGoalDetailBlocState() when $default != null:
return $default(_that.status,_that.premadeGoal,_that.existingGoal,_that.createdGoalId);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeGoalDetailBlocState implements PremadeGoalDetailBlocState {
  const _PremadeGoalDetailBlocState({this.status = PremadeGoalDetailBlocStatus.initial, this.premadeGoal, this.existingGoal, this.createdGoalId});
  

@override@JsonKey() final  PremadeGoalDetailBlocStatus status;
@override final  PremadeGoal? premadeGoal;
@override final  Goal? existingGoal;
@override final  String? createdGoalId;

/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeGoalDetailBlocStateCopyWith<_PremadeGoalDetailBlocState> get copyWith => __$PremadeGoalDetailBlocStateCopyWithImpl<_PremadeGoalDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeGoalDetailBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.premadeGoal, premadeGoal) || other.premadeGoal == premadeGoal)&&(identical(other.existingGoal, existingGoal) || other.existingGoal == existingGoal)&&(identical(other.createdGoalId, createdGoalId) || other.createdGoalId == createdGoalId));
}


@override
int get hashCode => Object.hash(runtimeType,status,premadeGoal,existingGoal,createdGoalId);

@override
String toString() {
  return 'PremadeGoalDetailBlocState(status: $status, premadeGoal: $premadeGoal, existingGoal: $existingGoal, createdGoalId: $createdGoalId)';
}


}

/// @nodoc
abstract mixin class _$PremadeGoalDetailBlocStateCopyWith<$Res> implements $PremadeGoalDetailBlocStateCopyWith<$Res> {
  factory _$PremadeGoalDetailBlocStateCopyWith(_PremadeGoalDetailBlocState value, $Res Function(_PremadeGoalDetailBlocState) _then) = __$PremadeGoalDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 PremadeGoalDetailBlocStatus status, PremadeGoal? premadeGoal, Goal? existingGoal, String? createdGoalId
});


@override $PremadeGoalCopyWith<$Res>? get premadeGoal;@override $GoalCopyWith<$Res>? get existingGoal;

}
/// @nodoc
class __$PremadeGoalDetailBlocStateCopyWithImpl<$Res>
    implements _$PremadeGoalDetailBlocStateCopyWith<$Res> {
  __$PremadeGoalDetailBlocStateCopyWithImpl(this._self, this._then);

  final _PremadeGoalDetailBlocState _self;
  final $Res Function(_PremadeGoalDetailBlocState) _then;

/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? premadeGoal = freezed,Object? existingGoal = freezed,Object? createdGoalId = freezed,}) {
  return _then(_PremadeGoalDetailBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PremadeGoalDetailBlocStatus,premadeGoal: freezed == premadeGoal ? _self.premadeGoal : premadeGoal // ignore: cast_nullable_to_non_nullable
as PremadeGoal?,existingGoal: freezed == existingGoal ? _self.existingGoal : existingGoal // ignore: cast_nullable_to_non_nullable
as Goal?,createdGoalId: freezed == createdGoalId ? _self.createdGoalId : createdGoalId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PremadeGoalCopyWith<$Res>? get premadeGoal {
    if (_self.premadeGoal == null) {
    return null;
  }

  return $PremadeGoalCopyWith<$Res>(_self.premadeGoal!, (value) {
    return _then(_self.copyWith(premadeGoal: value));
  });
}/// Create a copy of PremadeGoalDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GoalCopyWith<$Res>? get existingGoal {
    if (_self.existingGoal == null) {
    return null;
  }

  return $GoalCopyWith<$Res>(_self.existingGoal!, (value) {
    return _then(_self.copyWith(existingGoal: value));
  });
}
}

// dart format on
