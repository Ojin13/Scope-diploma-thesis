// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adventure_board_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdventureBoardBlocEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdventureBoardBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent()';
}


}

/// @nodoc
class $AdventureBoardBlocEventCopyWith<$Res>  {
$AdventureBoardBlocEventCopyWith(AdventureBoardBlocEvent _, $Res Function(AdventureBoardBlocEvent) __);
}


/// Adds pattern-matching-related methods to [AdventureBoardBlocEvent].
extension AdventureBoardBlocEventPatterns on AdventureBoardBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchQuests value)?  watchQuests,TResult Function( _RetryWatch value)?  retryWatch,TResult Function( _ActivateQuest value)?  activateQuest,TResult Function( _RetryQuest value)?  retryQuest,TResult Function( _CancelQuest value)?  cancelQuest,TResult Function( _RefreshVisibility value)?  refreshVisibility,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchQuests() when watchQuests != null:
return watchQuests(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _ActivateQuest() when activateQuest != null:
return activateQuest(_that);case _RetryQuest() when retryQuest != null:
return retryQuest(_that);case _CancelQuest() when cancelQuest != null:
return cancelQuest(_that);case _RefreshVisibility() when refreshVisibility != null:
return refreshVisibility(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchQuests value)  watchQuests,required TResult Function( _RetryWatch value)  retryWatch,required TResult Function( _ActivateQuest value)  activateQuest,required TResult Function( _RetryQuest value)  retryQuest,required TResult Function( _CancelQuest value)  cancelQuest,required TResult Function( _RefreshVisibility value)  refreshVisibility,}){
final _that = this;
switch (_that) {
case _WatchQuests():
return watchQuests(_that);case _RetryWatch():
return retryWatch(_that);case _ActivateQuest():
return activateQuest(_that);case _RetryQuest():
return retryQuest(_that);case _CancelQuest():
return cancelQuest(_that);case _RefreshVisibility():
return refreshVisibility(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchQuests value)?  watchQuests,TResult? Function( _RetryWatch value)?  retryWatch,TResult? Function( _ActivateQuest value)?  activateQuest,TResult? Function( _RetryQuest value)?  retryQuest,TResult? Function( _CancelQuest value)?  cancelQuest,TResult? Function( _RefreshVisibility value)?  refreshVisibility,}){
final _that = this;
switch (_that) {
case _WatchQuests() when watchQuests != null:
return watchQuests(_that);case _RetryWatch() when retryWatch != null:
return retryWatch(_that);case _ActivateQuest() when activateQuest != null:
return activateQuest(_that);case _RetryQuest() when retryQuest != null:
return retryQuest(_that);case _CancelQuest() when cancelQuest != null:
return cancelQuest(_that);case _RefreshVisibility() when refreshVisibility != null:
return refreshVisibility(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchQuests,TResult Function()?  retryWatch,TResult Function( AdventureQuest quest)?  activateQuest,TResult Function( AdventureQuest quest)?  retryQuest,TResult Function( AdventureQuest quest)?  cancelQuest,TResult Function()?  refreshVisibility,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchQuests() when watchQuests != null:
return watchQuests();case _RetryWatch() when retryWatch != null:
return retryWatch();case _ActivateQuest() when activateQuest != null:
return activateQuest(_that.quest);case _RetryQuest() when retryQuest != null:
return retryQuest(_that.quest);case _CancelQuest() when cancelQuest != null:
return cancelQuest(_that.quest);case _RefreshVisibility() when refreshVisibility != null:
return refreshVisibility();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchQuests,required TResult Function()  retryWatch,required TResult Function( AdventureQuest quest)  activateQuest,required TResult Function( AdventureQuest quest)  retryQuest,required TResult Function( AdventureQuest quest)  cancelQuest,required TResult Function()  refreshVisibility,}) {final _that = this;
switch (_that) {
case _WatchQuests():
return watchQuests();case _RetryWatch():
return retryWatch();case _ActivateQuest():
return activateQuest(_that.quest);case _RetryQuest():
return retryQuest(_that.quest);case _CancelQuest():
return cancelQuest(_that.quest);case _RefreshVisibility():
return refreshVisibility();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchQuests,TResult? Function()?  retryWatch,TResult? Function( AdventureQuest quest)?  activateQuest,TResult? Function( AdventureQuest quest)?  retryQuest,TResult? Function( AdventureQuest quest)?  cancelQuest,TResult? Function()?  refreshVisibility,}) {final _that = this;
switch (_that) {
case _WatchQuests() when watchQuests != null:
return watchQuests();case _RetryWatch() when retryWatch != null:
return retryWatch();case _ActivateQuest() when activateQuest != null:
return activateQuest(_that.quest);case _RetryQuest() when retryQuest != null:
return retryQuest(_that.quest);case _CancelQuest() when cancelQuest != null:
return cancelQuest(_that.quest);case _RefreshVisibility() when refreshVisibility != null:
return refreshVisibility();case _:
  return null;

}
}

}

/// @nodoc


class _WatchQuests with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _WatchQuests();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.watchQuests'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchQuests);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.watchQuests()';
}


}




/// @nodoc


class _RetryWatch with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _RetryWatch();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.retryWatch'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryWatch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.retryWatch()';
}


}




/// @nodoc


class _ActivateQuest with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _ActivateQuest({required this.quest});
  

 final  AdventureQuest quest;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivateQuestCopyWith<_ActivateQuest> get copyWith => __$ActivateQuestCopyWithImpl<_ActivateQuest>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.activateQuest'))
    ..add(DiagnosticsProperty('quest', quest));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivateQuest&&(identical(other.quest, quest) || other.quest == quest));
}


@override
int get hashCode => Object.hash(runtimeType,quest);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.activateQuest(quest: $quest)';
}


}

/// @nodoc
abstract mixin class _$ActivateQuestCopyWith<$Res> implements $AdventureBoardBlocEventCopyWith<$Res> {
  factory _$ActivateQuestCopyWith(_ActivateQuest value, $Res Function(_ActivateQuest) _then) = __$ActivateQuestCopyWithImpl;
@useResult
$Res call({
 AdventureQuest quest
});


$AdventureQuestCopyWith<$Res> get quest;

}
/// @nodoc
class __$ActivateQuestCopyWithImpl<$Res>
    implements _$ActivateQuestCopyWith<$Res> {
  __$ActivateQuestCopyWithImpl(this._self, this._then);

  final _ActivateQuest _self;
  final $Res Function(_ActivateQuest) _then;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quest = null,}) {
  return _then(_ActivateQuest(
quest: null == quest ? _self.quest : quest // ignore: cast_nullable_to_non_nullable
as AdventureQuest,
  ));
}

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdventureQuestCopyWith<$Res> get quest {
  
  return $AdventureQuestCopyWith<$Res>(_self.quest, (value) {
    return _then(_self.copyWith(quest: value));
  });
}
}

/// @nodoc


class _RetryQuest with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _RetryQuest({required this.quest});
  

 final  AdventureQuest quest;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetryQuestCopyWith<_RetryQuest> get copyWith => __$RetryQuestCopyWithImpl<_RetryQuest>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.retryQuest'))
    ..add(DiagnosticsProperty('quest', quest));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryQuest&&(identical(other.quest, quest) || other.quest == quest));
}


@override
int get hashCode => Object.hash(runtimeType,quest);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.retryQuest(quest: $quest)';
}


}

/// @nodoc
abstract mixin class _$RetryQuestCopyWith<$Res> implements $AdventureBoardBlocEventCopyWith<$Res> {
  factory _$RetryQuestCopyWith(_RetryQuest value, $Res Function(_RetryQuest) _then) = __$RetryQuestCopyWithImpl;
@useResult
$Res call({
 AdventureQuest quest
});


$AdventureQuestCopyWith<$Res> get quest;

}
/// @nodoc
class __$RetryQuestCopyWithImpl<$Res>
    implements _$RetryQuestCopyWith<$Res> {
  __$RetryQuestCopyWithImpl(this._self, this._then);

  final _RetryQuest _self;
  final $Res Function(_RetryQuest) _then;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quest = null,}) {
  return _then(_RetryQuest(
quest: null == quest ? _self.quest : quest // ignore: cast_nullable_to_non_nullable
as AdventureQuest,
  ));
}

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdventureQuestCopyWith<$Res> get quest {
  
  return $AdventureQuestCopyWith<$Res>(_self.quest, (value) {
    return _then(_self.copyWith(quest: value));
  });
}
}

/// @nodoc


class _CancelQuest with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _CancelQuest({required this.quest});
  

 final  AdventureQuest quest;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelQuestCopyWith<_CancelQuest> get copyWith => __$CancelQuestCopyWithImpl<_CancelQuest>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.cancelQuest'))
    ..add(DiagnosticsProperty('quest', quest));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelQuest&&(identical(other.quest, quest) || other.quest == quest));
}


@override
int get hashCode => Object.hash(runtimeType,quest);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.cancelQuest(quest: $quest)';
}


}

/// @nodoc
abstract mixin class _$CancelQuestCopyWith<$Res> implements $AdventureBoardBlocEventCopyWith<$Res> {
  factory _$CancelQuestCopyWith(_CancelQuest value, $Res Function(_CancelQuest) _then) = __$CancelQuestCopyWithImpl;
@useResult
$Res call({
 AdventureQuest quest
});


$AdventureQuestCopyWith<$Res> get quest;

}
/// @nodoc
class __$CancelQuestCopyWithImpl<$Res>
    implements _$CancelQuestCopyWith<$Res> {
  __$CancelQuestCopyWithImpl(this._self, this._then);

  final _CancelQuest _self;
  final $Res Function(_CancelQuest) _then;

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quest = null,}) {
  return _then(_CancelQuest(
quest: null == quest ? _self.quest : quest // ignore: cast_nullable_to_non_nullable
as AdventureQuest,
  ));
}

/// Create a copy of AdventureBoardBlocEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdventureQuestCopyWith<$Res> get quest {
  
  return $AdventureQuestCopyWith<$Res>(_self.quest, (value) {
    return _then(_self.copyWith(quest: value));
  });
}
}

/// @nodoc


class _RefreshVisibility with DiagnosticableTreeMixin implements AdventureBoardBlocEvent {
  const _RefreshVisibility();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocEvent.refreshVisibility'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshVisibility);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocEvent.refreshVisibility()';
}


}




/// @nodoc
mixin _$AdventureBoardBlocState implements DiagnosticableTreeMixin {

 AdventureBoardBlocStatus get blocStatus; List<AdventureQuestViewData> get quests; int get availableActivations; Set<String> get inFlightQuestIds;
/// Create a copy of AdventureBoardBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdventureBoardBlocStateCopyWith<AdventureBoardBlocState> get copyWith => _$AdventureBoardBlocStateCopyWithImpl<AdventureBoardBlocState>(this as AdventureBoardBlocState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocState'))
    ..add(DiagnosticsProperty('blocStatus', blocStatus))..add(DiagnosticsProperty('quests', quests))..add(DiagnosticsProperty('availableActivations', availableActivations))..add(DiagnosticsProperty('inFlightQuestIds', inFlightQuestIds));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdventureBoardBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other.quests, quests)&&(identical(other.availableActivations, availableActivations) || other.availableActivations == availableActivations)&&const DeepCollectionEquality().equals(other.inFlightQuestIds, inFlightQuestIds));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(quests),availableActivations,const DeepCollectionEquality().hash(inFlightQuestIds));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocState(blocStatus: $blocStatus, quests: $quests, availableActivations: $availableActivations, inFlightQuestIds: $inFlightQuestIds)';
}


}

/// @nodoc
abstract mixin class $AdventureBoardBlocStateCopyWith<$Res>  {
  factory $AdventureBoardBlocStateCopyWith(AdventureBoardBlocState value, $Res Function(AdventureBoardBlocState) _then) = _$AdventureBoardBlocStateCopyWithImpl;
@useResult
$Res call({
 AdventureBoardBlocStatus blocStatus, List<AdventureQuestViewData> quests, int availableActivations, Set<String> inFlightQuestIds
});




}
/// @nodoc
class _$AdventureBoardBlocStateCopyWithImpl<$Res>
    implements $AdventureBoardBlocStateCopyWith<$Res> {
  _$AdventureBoardBlocStateCopyWithImpl(this._self, this._then);

  final AdventureBoardBlocState _self;
  final $Res Function(AdventureBoardBlocState) _then;

/// Create a copy of AdventureBoardBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? quests = null,Object? availableActivations = null,Object? inFlightQuestIds = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AdventureBoardBlocStatus,quests: null == quests ? _self.quests : quests // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestViewData>,availableActivations: null == availableActivations ? _self.availableActivations : availableActivations // ignore: cast_nullable_to_non_nullable
as int,inFlightQuestIds: null == inFlightQuestIds ? _self.inFlightQuestIds : inFlightQuestIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdventureBoardBlocState].
extension AdventureBoardBlocStatePatterns on AdventureBoardBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdventureBoardBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdventureBoardBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdventureBoardBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AdventureBoardBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdventureBoardBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AdventureBoardBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdventureBoardBlocStatus blocStatus,  List<AdventureQuestViewData> quests,  int availableActivations,  Set<String> inFlightQuestIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdventureBoardBlocState() when $default != null:
return $default(_that.blocStatus,_that.quests,_that.availableActivations,_that.inFlightQuestIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdventureBoardBlocStatus blocStatus,  List<AdventureQuestViewData> quests,  int availableActivations,  Set<String> inFlightQuestIds)  $default,) {final _that = this;
switch (_that) {
case _AdventureBoardBlocState():
return $default(_that.blocStatus,_that.quests,_that.availableActivations,_that.inFlightQuestIds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdventureBoardBlocStatus blocStatus,  List<AdventureQuestViewData> quests,  int availableActivations,  Set<String> inFlightQuestIds)?  $default,) {final _that = this;
switch (_that) {
case _AdventureBoardBlocState() when $default != null:
return $default(_that.blocStatus,_that.quests,_that.availableActivations,_that.inFlightQuestIds);case _:
  return null;

}
}

}

/// @nodoc


class _AdventureBoardBlocState with DiagnosticableTreeMixin implements AdventureBoardBlocState {
  const _AdventureBoardBlocState({this.blocStatus = AdventureBoardBlocStatus.loading, final  List<AdventureQuestViewData> quests = const [], this.availableActivations = 0, final  Set<String> inFlightQuestIds = const <String>{}}): _quests = quests,_inFlightQuestIds = inFlightQuestIds;
  

@override@JsonKey() final  AdventureBoardBlocStatus blocStatus;
 final  List<AdventureQuestViewData> _quests;
@override@JsonKey() List<AdventureQuestViewData> get quests {
  if (_quests is EqualUnmodifiableListView) return _quests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quests);
}

@override@JsonKey() final  int availableActivations;
 final  Set<String> _inFlightQuestIds;
@override@JsonKey() Set<String> get inFlightQuestIds {
  if (_inFlightQuestIds is EqualUnmodifiableSetView) return _inFlightQuestIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightQuestIds);
}


/// Create a copy of AdventureBoardBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdventureBoardBlocStateCopyWith<_AdventureBoardBlocState> get copyWith => __$AdventureBoardBlocStateCopyWithImpl<_AdventureBoardBlocState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AdventureBoardBlocState'))
    ..add(DiagnosticsProperty('blocStatus', blocStatus))..add(DiagnosticsProperty('quests', quests))..add(DiagnosticsProperty('availableActivations', availableActivations))..add(DiagnosticsProperty('inFlightQuestIds', inFlightQuestIds));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdventureBoardBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&const DeepCollectionEquality().equals(other._quests, _quests)&&(identical(other.availableActivations, availableActivations) || other.availableActivations == availableActivations)&&const DeepCollectionEquality().equals(other._inFlightQuestIds, _inFlightQuestIds));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,const DeepCollectionEquality().hash(_quests),availableActivations,const DeepCollectionEquality().hash(_inFlightQuestIds));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AdventureBoardBlocState(blocStatus: $blocStatus, quests: $quests, availableActivations: $availableActivations, inFlightQuestIds: $inFlightQuestIds)';
}


}

/// @nodoc
abstract mixin class _$AdventureBoardBlocStateCopyWith<$Res> implements $AdventureBoardBlocStateCopyWith<$Res> {
  factory _$AdventureBoardBlocStateCopyWith(_AdventureBoardBlocState value, $Res Function(_AdventureBoardBlocState) _then) = __$AdventureBoardBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AdventureBoardBlocStatus blocStatus, List<AdventureQuestViewData> quests, int availableActivations, Set<String> inFlightQuestIds
});




}
/// @nodoc
class __$AdventureBoardBlocStateCopyWithImpl<$Res>
    implements _$AdventureBoardBlocStateCopyWith<$Res> {
  __$AdventureBoardBlocStateCopyWithImpl(this._self, this._then);

  final _AdventureBoardBlocState _self;
  final $Res Function(_AdventureBoardBlocState) _then;

/// Create a copy of AdventureBoardBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? quests = null,Object? availableActivations = null,Object? inFlightQuestIds = null,}) {
  return _then(_AdventureBoardBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AdventureBoardBlocStatus,quests: null == quests ? _self._quests : quests // ignore: cast_nullable_to_non_nullable
as List<AdventureQuestViewData>,availableActivations: null == availableActivations ? _self.availableActivations : availableActivations // ignore: cast_nullable_to_non_nullable
as int,inFlightQuestIds: null == inFlightQuestIds ? _self._inFlightQuestIds : inFlightQuestIds // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
