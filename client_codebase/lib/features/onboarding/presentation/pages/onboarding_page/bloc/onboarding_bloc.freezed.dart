// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent()';
}


}

/// @nodoc
class $OnboardingBlocEventCopyWith<$Res>  {
$OnboardingBlocEventCopyWith(OnboardingBlocEvent _, $Res Function(OnboardingBlocEvent) __);
}


/// Adds pattern-matching-related methods to [OnboardingBlocEvent].
extension OnboardingBlocEventPatterns on OnboardingBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadSavedProgressEvent value)?  loadSavedProgress,TResult Function( _NextPageEvent value)?  nextPage,TResult Function( _PreviousPageEvent value)?  previousPage,TResult Function( _SkipToAccountCreationEvent value)?  skipToAccountCreation,TResult Function( _ToggleFocusAreaEvent value)?  toggleFocusArea,TResult Function( _SetExperienceLevelEvent value)?  setExperienceLevel,TResult Function( _SetGenderEvent value)?  setGender,TResult Function( _SetBirthYearEvent value)?  setBirthYear,TResult Function( _CompleteOnboardingEvent value)?  completeOnboarding,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadSavedProgressEvent() when loadSavedProgress != null:
return loadSavedProgress(_that);case _NextPageEvent() when nextPage != null:
return nextPage(_that);case _PreviousPageEvent() when previousPage != null:
return previousPage(_that);case _SkipToAccountCreationEvent() when skipToAccountCreation != null:
return skipToAccountCreation(_that);case _ToggleFocusAreaEvent() when toggleFocusArea != null:
return toggleFocusArea(_that);case _SetExperienceLevelEvent() when setExperienceLevel != null:
return setExperienceLevel(_that);case _SetGenderEvent() when setGender != null:
return setGender(_that);case _SetBirthYearEvent() when setBirthYear != null:
return setBirthYear(_that);case _CompleteOnboardingEvent() when completeOnboarding != null:
return completeOnboarding(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadSavedProgressEvent value)  loadSavedProgress,required TResult Function( _NextPageEvent value)  nextPage,required TResult Function( _PreviousPageEvent value)  previousPage,required TResult Function( _SkipToAccountCreationEvent value)  skipToAccountCreation,required TResult Function( _ToggleFocusAreaEvent value)  toggleFocusArea,required TResult Function( _SetExperienceLevelEvent value)  setExperienceLevel,required TResult Function( _SetGenderEvent value)  setGender,required TResult Function( _SetBirthYearEvent value)  setBirthYear,required TResult Function( _CompleteOnboardingEvent value)  completeOnboarding,}){
final _that = this;
switch (_that) {
case _LoadSavedProgressEvent():
return loadSavedProgress(_that);case _NextPageEvent():
return nextPage(_that);case _PreviousPageEvent():
return previousPage(_that);case _SkipToAccountCreationEvent():
return skipToAccountCreation(_that);case _ToggleFocusAreaEvent():
return toggleFocusArea(_that);case _SetExperienceLevelEvent():
return setExperienceLevel(_that);case _SetGenderEvent():
return setGender(_that);case _SetBirthYearEvent():
return setBirthYear(_that);case _CompleteOnboardingEvent():
return completeOnboarding(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadSavedProgressEvent value)?  loadSavedProgress,TResult? Function( _NextPageEvent value)?  nextPage,TResult? Function( _PreviousPageEvent value)?  previousPage,TResult? Function( _SkipToAccountCreationEvent value)?  skipToAccountCreation,TResult? Function( _ToggleFocusAreaEvent value)?  toggleFocusArea,TResult? Function( _SetExperienceLevelEvent value)?  setExperienceLevel,TResult? Function( _SetGenderEvent value)?  setGender,TResult? Function( _SetBirthYearEvent value)?  setBirthYear,TResult? Function( _CompleteOnboardingEvent value)?  completeOnboarding,}){
final _that = this;
switch (_that) {
case _LoadSavedProgressEvent() when loadSavedProgress != null:
return loadSavedProgress(_that);case _NextPageEvent() when nextPage != null:
return nextPage(_that);case _PreviousPageEvent() when previousPage != null:
return previousPage(_that);case _SkipToAccountCreationEvent() when skipToAccountCreation != null:
return skipToAccountCreation(_that);case _ToggleFocusAreaEvent() when toggleFocusArea != null:
return toggleFocusArea(_that);case _SetExperienceLevelEvent() when setExperienceLevel != null:
return setExperienceLevel(_that);case _SetGenderEvent() when setGender != null:
return setGender(_that);case _SetBirthYearEvent() when setBirthYear != null:
return setBirthYear(_that);case _CompleteOnboardingEvent() when completeOnboarding != null:
return completeOnboarding(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadSavedProgress,TResult Function()?  nextPage,TResult Function()?  previousPage,TResult Function()?  skipToAccountCreation,TResult Function( RealLifeStatType statType)?  toggleFocusArea,TResult Function( OnboardingExperienceLevel level)?  setExperienceLevel,TResult Function( OnboardingGender gender)?  setGender,TResult Function( int birthYear)?  setBirthYear,TResult Function()?  completeOnboarding,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadSavedProgressEvent() when loadSavedProgress != null:
return loadSavedProgress();case _NextPageEvent() when nextPage != null:
return nextPage();case _PreviousPageEvent() when previousPage != null:
return previousPage();case _SkipToAccountCreationEvent() when skipToAccountCreation != null:
return skipToAccountCreation();case _ToggleFocusAreaEvent() when toggleFocusArea != null:
return toggleFocusArea(_that.statType);case _SetExperienceLevelEvent() when setExperienceLevel != null:
return setExperienceLevel(_that.level);case _SetGenderEvent() when setGender != null:
return setGender(_that.gender);case _SetBirthYearEvent() when setBirthYear != null:
return setBirthYear(_that.birthYear);case _CompleteOnboardingEvent() when completeOnboarding != null:
return completeOnboarding();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadSavedProgress,required TResult Function()  nextPage,required TResult Function()  previousPage,required TResult Function()  skipToAccountCreation,required TResult Function( RealLifeStatType statType)  toggleFocusArea,required TResult Function( OnboardingExperienceLevel level)  setExperienceLevel,required TResult Function( OnboardingGender gender)  setGender,required TResult Function( int birthYear)  setBirthYear,required TResult Function()  completeOnboarding,}) {final _that = this;
switch (_that) {
case _LoadSavedProgressEvent():
return loadSavedProgress();case _NextPageEvent():
return nextPage();case _PreviousPageEvent():
return previousPage();case _SkipToAccountCreationEvent():
return skipToAccountCreation();case _ToggleFocusAreaEvent():
return toggleFocusArea(_that.statType);case _SetExperienceLevelEvent():
return setExperienceLevel(_that.level);case _SetGenderEvent():
return setGender(_that.gender);case _SetBirthYearEvent():
return setBirthYear(_that.birthYear);case _CompleteOnboardingEvent():
return completeOnboarding();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadSavedProgress,TResult? Function()?  nextPage,TResult? Function()?  previousPage,TResult? Function()?  skipToAccountCreation,TResult? Function( RealLifeStatType statType)?  toggleFocusArea,TResult? Function( OnboardingExperienceLevel level)?  setExperienceLevel,TResult? Function( OnboardingGender gender)?  setGender,TResult? Function( int birthYear)?  setBirthYear,TResult? Function()?  completeOnboarding,}) {final _that = this;
switch (_that) {
case _LoadSavedProgressEvent() when loadSavedProgress != null:
return loadSavedProgress();case _NextPageEvent() when nextPage != null:
return nextPage();case _PreviousPageEvent() when previousPage != null:
return previousPage();case _SkipToAccountCreationEvent() when skipToAccountCreation != null:
return skipToAccountCreation();case _ToggleFocusAreaEvent() when toggleFocusArea != null:
return toggleFocusArea(_that.statType);case _SetExperienceLevelEvent() when setExperienceLevel != null:
return setExperienceLevel(_that.level);case _SetGenderEvent() when setGender != null:
return setGender(_that.gender);case _SetBirthYearEvent() when setBirthYear != null:
return setBirthYear(_that.birthYear);case _CompleteOnboardingEvent() when completeOnboarding != null:
return completeOnboarding();case _:
  return null;

}
}

}

/// @nodoc


class _LoadSavedProgressEvent implements OnboardingBlocEvent {
  const _LoadSavedProgressEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadSavedProgressEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent.loadSavedProgress()';
}


}




/// @nodoc


class _NextPageEvent implements OnboardingBlocEvent {
  const _NextPageEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NextPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent.nextPage()';
}


}




/// @nodoc


class _PreviousPageEvent implements OnboardingBlocEvent {
  const _PreviousPageEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreviousPageEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent.previousPage()';
}


}




/// @nodoc


class _SkipToAccountCreationEvent implements OnboardingBlocEvent {
  const _SkipToAccountCreationEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SkipToAccountCreationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent.skipToAccountCreation()';
}


}




/// @nodoc


class _ToggleFocusAreaEvent implements OnboardingBlocEvent {
  const _ToggleFocusAreaEvent(this.statType);
  

 final  RealLifeStatType statType;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleFocusAreaEventCopyWith<_ToggleFocusAreaEvent> get copyWith => __$ToggleFocusAreaEventCopyWithImpl<_ToggleFocusAreaEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleFocusAreaEvent&&(identical(other.statType, statType) || other.statType == statType));
}


@override
int get hashCode => Object.hash(runtimeType,statType);

@override
String toString() {
  return 'OnboardingBlocEvent.toggleFocusArea(statType: $statType)';
}


}

/// @nodoc
abstract mixin class _$ToggleFocusAreaEventCopyWith<$Res> implements $OnboardingBlocEventCopyWith<$Res> {
  factory _$ToggleFocusAreaEventCopyWith(_ToggleFocusAreaEvent value, $Res Function(_ToggleFocusAreaEvent) _then) = __$ToggleFocusAreaEventCopyWithImpl;
@useResult
$Res call({
 RealLifeStatType statType
});




}
/// @nodoc
class __$ToggleFocusAreaEventCopyWithImpl<$Res>
    implements _$ToggleFocusAreaEventCopyWith<$Res> {
  __$ToggleFocusAreaEventCopyWithImpl(this._self, this._then);

  final _ToggleFocusAreaEvent _self;
  final $Res Function(_ToggleFocusAreaEvent) _then;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statType = null,}) {
  return _then(_ToggleFocusAreaEvent(
null == statType ? _self.statType : statType // ignore: cast_nullable_to_non_nullable
as RealLifeStatType,
  ));
}


}

/// @nodoc


class _SetExperienceLevelEvent implements OnboardingBlocEvent {
  const _SetExperienceLevelEvent(this.level);
  

 final  OnboardingExperienceLevel level;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetExperienceLevelEventCopyWith<_SetExperienceLevelEvent> get copyWith => __$SetExperienceLevelEventCopyWithImpl<_SetExperienceLevelEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetExperienceLevelEvent&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,level);

@override
String toString() {
  return 'OnboardingBlocEvent.setExperienceLevel(level: $level)';
}


}

/// @nodoc
abstract mixin class _$SetExperienceLevelEventCopyWith<$Res> implements $OnboardingBlocEventCopyWith<$Res> {
  factory _$SetExperienceLevelEventCopyWith(_SetExperienceLevelEvent value, $Res Function(_SetExperienceLevelEvent) _then) = __$SetExperienceLevelEventCopyWithImpl;
@useResult
$Res call({
 OnboardingExperienceLevel level
});




}
/// @nodoc
class __$SetExperienceLevelEventCopyWithImpl<$Res>
    implements _$SetExperienceLevelEventCopyWith<$Res> {
  __$SetExperienceLevelEventCopyWithImpl(this._self, this._then);

  final _SetExperienceLevelEvent _self;
  final $Res Function(_SetExperienceLevelEvent) _then;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? level = null,}) {
  return _then(_SetExperienceLevelEvent(
null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as OnboardingExperienceLevel,
  ));
}


}

/// @nodoc


class _SetGenderEvent implements OnboardingBlocEvent {
  const _SetGenderEvent(this.gender);
  

 final  OnboardingGender gender;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetGenderEventCopyWith<_SetGenderEvent> get copyWith => __$SetGenderEventCopyWithImpl<_SetGenderEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetGenderEvent&&(identical(other.gender, gender) || other.gender == gender));
}


@override
int get hashCode => Object.hash(runtimeType,gender);

@override
String toString() {
  return 'OnboardingBlocEvent.setGender(gender: $gender)';
}


}

/// @nodoc
abstract mixin class _$SetGenderEventCopyWith<$Res> implements $OnboardingBlocEventCopyWith<$Res> {
  factory _$SetGenderEventCopyWith(_SetGenderEvent value, $Res Function(_SetGenderEvent) _then) = __$SetGenderEventCopyWithImpl;
@useResult
$Res call({
 OnboardingGender gender
});




}
/// @nodoc
class __$SetGenderEventCopyWithImpl<$Res>
    implements _$SetGenderEventCopyWith<$Res> {
  __$SetGenderEventCopyWithImpl(this._self, this._then);

  final _SetGenderEvent _self;
  final $Res Function(_SetGenderEvent) _then;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gender = null,}) {
  return _then(_SetGenderEvent(
null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender,
  ));
}


}

/// @nodoc


class _SetBirthYearEvent implements OnboardingBlocEvent {
  const _SetBirthYearEvent(this.birthYear);
  

 final  int birthYear;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetBirthYearEventCopyWith<_SetBirthYearEvent> get copyWith => __$SetBirthYearEventCopyWithImpl<_SetBirthYearEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetBirthYearEvent&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear));
}


@override
int get hashCode => Object.hash(runtimeType,birthYear);

@override
String toString() {
  return 'OnboardingBlocEvent.setBirthYear(birthYear: $birthYear)';
}


}

/// @nodoc
abstract mixin class _$SetBirthYearEventCopyWith<$Res> implements $OnboardingBlocEventCopyWith<$Res> {
  factory _$SetBirthYearEventCopyWith(_SetBirthYearEvent value, $Res Function(_SetBirthYearEvent) _then) = __$SetBirthYearEventCopyWithImpl;
@useResult
$Res call({
 int birthYear
});




}
/// @nodoc
class __$SetBirthYearEventCopyWithImpl<$Res>
    implements _$SetBirthYearEventCopyWith<$Res> {
  __$SetBirthYearEventCopyWithImpl(this._self, this._then);

  final _SetBirthYearEvent _self;
  final $Res Function(_SetBirthYearEvent) _then;

/// Create a copy of OnboardingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? birthYear = null,}) {
  return _then(_SetBirthYearEvent(
null == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CompleteOnboardingEvent implements OnboardingBlocEvent {
  const _CompleteOnboardingEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteOnboardingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OnboardingBlocEvent.completeOnboarding()';
}


}




/// @nodoc
mixin _$OnboardingBlocState {

 int get currentPage; int get totalPages; List<RealLifeStatType> get focusAreas; OnboardingExperienceLevel? get experienceLevel; OnboardingGender? get gender; int? get birthYear; OnboardingStatus get status;
/// Create a copy of OnboardingBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingBlocStateCopyWith<OnboardingBlocState> get copyWith => _$OnboardingBlocStateCopyWithImpl<OnboardingBlocState>(this as OnboardingBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingBlocState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&const DeepCollectionEquality().equals(other.focusAreas, focusAreas)&&(identical(other.experienceLevel, experienceLevel) || other.experienceLevel == experienceLevel)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,totalPages,const DeepCollectionEquality().hash(focusAreas),experienceLevel,gender,birthYear,status);

@override
String toString() {
  return 'OnboardingBlocState(currentPage: $currentPage, totalPages: $totalPages, focusAreas: $focusAreas, experienceLevel: $experienceLevel, gender: $gender, birthYear: $birthYear, status: $status)';
}


}

/// @nodoc
abstract mixin class $OnboardingBlocStateCopyWith<$Res>  {
  factory $OnboardingBlocStateCopyWith(OnboardingBlocState value, $Res Function(OnboardingBlocState) _then) = _$OnboardingBlocStateCopyWithImpl;
@useResult
$Res call({
 int currentPage, int totalPages, List<RealLifeStatType> focusAreas, OnboardingExperienceLevel? experienceLevel, OnboardingGender? gender, int? birthYear, OnboardingStatus status
});




}
/// @nodoc
class _$OnboardingBlocStateCopyWithImpl<$Res>
    implements $OnboardingBlocStateCopyWith<$Res> {
  _$OnboardingBlocStateCopyWithImpl(this._self, this._then);

  final OnboardingBlocState _self;
  final $Res Function(OnboardingBlocState) _then;

/// Create a copy of OnboardingBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentPage = null,Object? totalPages = null,Object? focusAreas = null,Object? experienceLevel = freezed,Object? gender = freezed,Object? birthYear = freezed,Object? status = null,}) {
  return _then(_self.copyWith(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,focusAreas: null == focusAreas ? _self.focusAreas : focusAreas // ignore: cast_nullable_to_non_nullable
as List<RealLifeStatType>,experienceLevel: freezed == experienceLevel ? _self.experienceLevel : experienceLevel // ignore: cast_nullable_to_non_nullable
as OnboardingExperienceLevel?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnboardingStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [OnboardingBlocState].
extension OnboardingBlocStatePatterns on OnboardingBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingBlocState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int currentPage,  int totalPages,  List<RealLifeStatType> focusAreas,  OnboardingExperienceLevel? experienceLevel,  OnboardingGender? gender,  int? birthYear,  OnboardingStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingBlocState() when $default != null:
return $default(_that.currentPage,_that.totalPages,_that.focusAreas,_that.experienceLevel,_that.gender,_that.birthYear,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int currentPage,  int totalPages,  List<RealLifeStatType> focusAreas,  OnboardingExperienceLevel? experienceLevel,  OnboardingGender? gender,  int? birthYear,  OnboardingStatus status)  $default,) {final _that = this;
switch (_that) {
case _OnboardingBlocState():
return $default(_that.currentPage,_that.totalPages,_that.focusAreas,_that.experienceLevel,_that.gender,_that.birthYear,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int currentPage,  int totalPages,  List<RealLifeStatType> focusAreas,  OnboardingExperienceLevel? experienceLevel,  OnboardingGender? gender,  int? birthYear,  OnboardingStatus status)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingBlocState() when $default != null:
return $default(_that.currentPage,_that.totalPages,_that.focusAreas,_that.experienceLevel,_that.gender,_that.birthYear,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingBlocState implements OnboardingBlocState {
  const _OnboardingBlocState({this.currentPage = 0, this.totalPages = 6, final  List<RealLifeStatType> focusAreas = const [], this.experienceLevel, this.gender, this.birthYear, this.status = OnboardingStatus.idle}): _focusAreas = focusAreas;
  

@override@JsonKey() final  int currentPage;
@override@JsonKey() final  int totalPages;
 final  List<RealLifeStatType> _focusAreas;
@override@JsonKey() List<RealLifeStatType> get focusAreas {
  if (_focusAreas is EqualUnmodifiableListView) return _focusAreas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_focusAreas);
}

@override final  OnboardingExperienceLevel? experienceLevel;
@override final  OnboardingGender? gender;
@override final  int? birthYear;
@override@JsonKey() final  OnboardingStatus status;

/// Create a copy of OnboardingBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingBlocStateCopyWith<_OnboardingBlocState> get copyWith => __$OnboardingBlocStateCopyWithImpl<_OnboardingBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingBlocState&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&const DeepCollectionEquality().equals(other._focusAreas, _focusAreas)&&(identical(other.experienceLevel, experienceLevel) || other.experienceLevel == experienceLevel)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,totalPages,const DeepCollectionEquality().hash(_focusAreas),experienceLevel,gender,birthYear,status);

@override
String toString() {
  return 'OnboardingBlocState(currentPage: $currentPage, totalPages: $totalPages, focusAreas: $focusAreas, experienceLevel: $experienceLevel, gender: $gender, birthYear: $birthYear, status: $status)';
}


}

/// @nodoc
abstract mixin class _$OnboardingBlocStateCopyWith<$Res> implements $OnboardingBlocStateCopyWith<$Res> {
  factory _$OnboardingBlocStateCopyWith(_OnboardingBlocState value, $Res Function(_OnboardingBlocState) _then) = __$OnboardingBlocStateCopyWithImpl;
@override @useResult
$Res call({
 int currentPage, int totalPages, List<RealLifeStatType> focusAreas, OnboardingExperienceLevel? experienceLevel, OnboardingGender? gender, int? birthYear, OnboardingStatus status
});




}
/// @nodoc
class __$OnboardingBlocStateCopyWithImpl<$Res>
    implements _$OnboardingBlocStateCopyWith<$Res> {
  __$OnboardingBlocStateCopyWithImpl(this._self, this._then);

  final _OnboardingBlocState _self;
  final $Res Function(_OnboardingBlocState) _then;

/// Create a copy of OnboardingBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? totalPages = null,Object? focusAreas = null,Object? experienceLevel = freezed,Object? gender = freezed,Object? birthYear = freezed,Object? status = null,}) {
  return _then(_OnboardingBlocState(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,focusAreas: null == focusAreas ? _self._focusAreas : focusAreas // ignore: cast_nullable_to_non_nullable
as List<RealLifeStatType>,experienceLevel: freezed == experienceLevel ? _self.experienceLevel : experienceLevel // ignore: cast_nullable_to_non_nullable
as OnboardingExperienceLevel?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as OnboardingGender?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OnboardingStatus,
  ));
}


}

// dart format on
