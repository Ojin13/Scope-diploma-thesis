// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArenaBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArenaBlocEvent()';
}


}

/// @nodoc
class $ArenaBlocEventCopyWith<$Res>  {
$ArenaBlocEventCopyWith(ArenaBlocEvent _, $Res Function(ArenaBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ArenaBlocEvent].
extension ArenaBlocEventPatterns on ArenaBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _StartedEvent value)?  started,TResult Function( _FightRequestedEvent value)?  fightRequested,TResult Function( _ReturnedFromBattleEvent value)?  returnedFromBattle,TResult Function( _BuyEntryRequestedEvent value)?  buyEntryRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightRequestedEvent() when fightRequested != null:
return fightRequested(_that);case _ReturnedFromBattleEvent() when returnedFromBattle != null:
return returnedFromBattle(_that);case _BuyEntryRequestedEvent() when buyEntryRequested != null:
return buyEntryRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _StartedEvent value)  started,required TResult Function( _FightRequestedEvent value)  fightRequested,required TResult Function( _ReturnedFromBattleEvent value)  returnedFromBattle,required TResult Function( _BuyEntryRequestedEvent value)  buyEntryRequested,}){
final _that = this;
switch (_that) {
case _StartedEvent():
return started(_that);case _FightRequestedEvent():
return fightRequested(_that);case _ReturnedFromBattleEvent():
return returnedFromBattle(_that);case _BuyEntryRequestedEvent():
return buyEntryRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _StartedEvent value)?  started,TResult? Function( _FightRequestedEvent value)?  fightRequested,TResult? Function( _ReturnedFromBattleEvent value)?  returnedFromBattle,TResult? Function( _BuyEntryRequestedEvent value)?  buyEntryRequested,}){
final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started(_that);case _FightRequestedEvent() when fightRequested != null:
return fightRequested(_that);case _ReturnedFromBattleEvent() when returnedFromBattle != null:
return returnedFromBattle(_that);case _BuyEntryRequestedEvent() when buyEntryRequested != null:
return buyEntryRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  fightRequested,TResult Function( bool isVictory)?  returnedFromBattle,TResult Function()?  buyEntryRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started();case _FightRequestedEvent() when fightRequested != null:
return fightRequested();case _ReturnedFromBattleEvent() when returnedFromBattle != null:
return returnedFromBattle(_that.isVictory);case _BuyEntryRequestedEvent() when buyEntryRequested != null:
return buyEntryRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  fightRequested,required TResult Function( bool isVictory)  returnedFromBattle,required TResult Function()  buyEntryRequested,}) {final _that = this;
switch (_that) {
case _StartedEvent():
return started();case _FightRequestedEvent():
return fightRequested();case _ReturnedFromBattleEvent():
return returnedFromBattle(_that.isVictory);case _BuyEntryRequestedEvent():
return buyEntryRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  fightRequested,TResult? Function( bool isVictory)?  returnedFromBattle,TResult? Function()?  buyEntryRequested,}) {final _that = this;
switch (_that) {
case _StartedEvent() when started != null:
return started();case _FightRequestedEvent() when fightRequested != null:
return fightRequested();case _ReturnedFromBattleEvent() when returnedFromBattle != null:
return returnedFromBattle(_that.isVictory);case _BuyEntryRequestedEvent() when buyEntryRequested != null:
return buyEntryRequested();case _:
  return null;

}
}

}

/// @nodoc


class _StartedEvent implements ArenaBlocEvent {
  const _StartedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArenaBlocEvent.started()';
}


}




/// @nodoc


class _FightRequestedEvent implements ArenaBlocEvent {
  const _FightRequestedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FightRequestedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArenaBlocEvent.fightRequested()';
}


}




/// @nodoc


class _ReturnedFromBattleEvent implements ArenaBlocEvent {
  const _ReturnedFromBattleEvent({required this.isVictory});
  

 final  bool isVictory;

/// Create a copy of ArenaBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReturnedFromBattleEventCopyWith<_ReturnedFromBattleEvent> get copyWith => __$ReturnedFromBattleEventCopyWithImpl<_ReturnedFromBattleEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReturnedFromBattleEvent&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory));
}


@override
int get hashCode => Object.hash(runtimeType,isVictory);

@override
String toString() {
  return 'ArenaBlocEvent.returnedFromBattle(isVictory: $isVictory)';
}


}

/// @nodoc
abstract mixin class _$ReturnedFromBattleEventCopyWith<$Res> implements $ArenaBlocEventCopyWith<$Res> {
  factory _$ReturnedFromBattleEventCopyWith(_ReturnedFromBattleEvent value, $Res Function(_ReturnedFromBattleEvent) _then) = __$ReturnedFromBattleEventCopyWithImpl;
@useResult
$Res call({
 bool isVictory
});




}
/// @nodoc
class __$ReturnedFromBattleEventCopyWithImpl<$Res>
    implements _$ReturnedFromBattleEventCopyWith<$Res> {
  __$ReturnedFromBattleEventCopyWithImpl(this._self, this._then);

  final _ReturnedFromBattleEvent _self;
  final $Res Function(_ReturnedFromBattleEvent) _then;

/// Create a copy of ArenaBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isVictory = null,}) {
  return _then(_ReturnedFromBattleEvent(
isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _BuyEntryRequestedEvent implements ArenaBlocEvent {
  const _BuyEntryRequestedEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BuyEntryRequestedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArenaBlocEvent.buyEntryRequested()';
}


}




/// @nodoc
mixin _$ArenaBlocState {

 ArenaBlocPhase get phase; int get availableCharges; int get totalCharges; bool get hasJournalEntryToday; bool get canBuyEntry; List<ArenaFightHistoryEntry> get fightHistory; bool get isFightHistoryLoading; String? get errorMessage;
/// Create a copy of ArenaBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaBlocStateCopyWith<ArenaBlocState> get copyWith => _$ArenaBlocStateCopyWithImpl<ArenaBlocState>(this as ArenaBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.availableCharges, availableCharges) || other.availableCharges == availableCharges)&&(identical(other.totalCharges, totalCharges) || other.totalCharges == totalCharges)&&(identical(other.hasJournalEntryToday, hasJournalEntryToday) || other.hasJournalEntryToday == hasJournalEntryToday)&&(identical(other.canBuyEntry, canBuyEntry) || other.canBuyEntry == canBuyEntry)&&const DeepCollectionEquality().equals(other.fightHistory, fightHistory)&&(identical(other.isFightHistoryLoading, isFightHistoryLoading) || other.isFightHistoryLoading == isFightHistoryLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,phase,availableCharges,totalCharges,hasJournalEntryToday,canBuyEntry,const DeepCollectionEquality().hash(fightHistory),isFightHistoryLoading,errorMessage);

@override
String toString() {
  return 'ArenaBlocState(phase: $phase, availableCharges: $availableCharges, totalCharges: $totalCharges, hasJournalEntryToday: $hasJournalEntryToday, canBuyEntry: $canBuyEntry, fightHistory: $fightHistory, isFightHistoryLoading: $isFightHistoryLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ArenaBlocStateCopyWith<$Res>  {
  factory $ArenaBlocStateCopyWith(ArenaBlocState value, $Res Function(ArenaBlocState) _then) = _$ArenaBlocStateCopyWithImpl;
@useResult
$Res call({
 ArenaBlocPhase phase, int availableCharges, int totalCharges, bool hasJournalEntryToday, bool canBuyEntry, List<ArenaFightHistoryEntry> fightHistory, bool isFightHistoryLoading, String? errorMessage
});




}
/// @nodoc
class _$ArenaBlocStateCopyWithImpl<$Res>
    implements $ArenaBlocStateCopyWith<$Res> {
  _$ArenaBlocStateCopyWithImpl(this._self, this._then);

  final ArenaBlocState _self;
  final $Res Function(ArenaBlocState) _then;

/// Create a copy of ArenaBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? availableCharges = null,Object? totalCharges = null,Object? hasJournalEntryToday = null,Object? canBuyEntry = null,Object? fightHistory = null,Object? isFightHistoryLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ArenaBlocPhase,availableCharges: null == availableCharges ? _self.availableCharges : availableCharges // ignore: cast_nullable_to_non_nullable
as int,totalCharges: null == totalCharges ? _self.totalCharges : totalCharges // ignore: cast_nullable_to_non_nullable
as int,hasJournalEntryToday: null == hasJournalEntryToday ? _self.hasJournalEntryToday : hasJournalEntryToday // ignore: cast_nullable_to_non_nullable
as bool,canBuyEntry: null == canBuyEntry ? _self.canBuyEntry : canBuyEntry // ignore: cast_nullable_to_non_nullable
as bool,fightHistory: null == fightHistory ? _self.fightHistory : fightHistory // ignore: cast_nullable_to_non_nullable
as List<ArenaFightHistoryEntry>,isFightHistoryLoading: null == isFightHistoryLoading ? _self.isFightHistoryLoading : isFightHistoryLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaBlocState].
extension ArenaBlocStatePatterns on ArenaBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ArenaBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArenaBlocPhase phase,  int availableCharges,  int totalCharges,  bool hasJournalEntryToday,  bool canBuyEntry,  List<ArenaFightHistoryEntry> fightHistory,  bool isFightHistoryLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaBlocState() when $default != null:
return $default(_that.phase,_that.availableCharges,_that.totalCharges,_that.hasJournalEntryToday,_that.canBuyEntry,_that.fightHistory,_that.isFightHistoryLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArenaBlocPhase phase,  int availableCharges,  int totalCharges,  bool hasJournalEntryToday,  bool canBuyEntry,  List<ArenaFightHistoryEntry> fightHistory,  bool isFightHistoryLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ArenaBlocState():
return $default(_that.phase,_that.availableCharges,_that.totalCharges,_that.hasJournalEntryToday,_that.canBuyEntry,_that.fightHistory,_that.isFightHistoryLoading,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArenaBlocPhase phase,  int availableCharges,  int totalCharges,  bool hasJournalEntryToday,  bool canBuyEntry,  List<ArenaFightHistoryEntry> fightHistory,  bool isFightHistoryLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ArenaBlocState() when $default != null:
return $default(_that.phase,_that.availableCharges,_that.totalCharges,_that.hasJournalEntryToday,_that.canBuyEntry,_that.fightHistory,_that.isFightHistoryLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ArenaBlocState implements ArenaBlocState {
  const _ArenaBlocState({this.phase = ArenaBlocPhase.loading, this.availableCharges = 0, this.totalCharges = 0, this.hasJournalEntryToday = false, this.canBuyEntry = false, final  List<ArenaFightHistoryEntry> fightHistory = const [], this.isFightHistoryLoading = false, this.errorMessage}): _fightHistory = fightHistory;
  

@override@JsonKey() final  ArenaBlocPhase phase;
@override@JsonKey() final  int availableCharges;
@override@JsonKey() final  int totalCharges;
@override@JsonKey() final  bool hasJournalEntryToday;
@override@JsonKey() final  bool canBuyEntry;
 final  List<ArenaFightHistoryEntry> _fightHistory;
@override@JsonKey() List<ArenaFightHistoryEntry> get fightHistory {
  if (_fightHistory is EqualUnmodifiableListView) return _fightHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fightHistory);
}

@override@JsonKey() final  bool isFightHistoryLoading;
@override final  String? errorMessage;

/// Create a copy of ArenaBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaBlocStateCopyWith<_ArenaBlocState> get copyWith => __$ArenaBlocStateCopyWithImpl<_ArenaBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaBlocState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.availableCharges, availableCharges) || other.availableCharges == availableCharges)&&(identical(other.totalCharges, totalCharges) || other.totalCharges == totalCharges)&&(identical(other.hasJournalEntryToday, hasJournalEntryToday) || other.hasJournalEntryToday == hasJournalEntryToday)&&(identical(other.canBuyEntry, canBuyEntry) || other.canBuyEntry == canBuyEntry)&&const DeepCollectionEquality().equals(other._fightHistory, _fightHistory)&&(identical(other.isFightHistoryLoading, isFightHistoryLoading) || other.isFightHistoryLoading == isFightHistoryLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,phase,availableCharges,totalCharges,hasJournalEntryToday,canBuyEntry,const DeepCollectionEquality().hash(_fightHistory),isFightHistoryLoading,errorMessage);

@override
String toString() {
  return 'ArenaBlocState(phase: $phase, availableCharges: $availableCharges, totalCharges: $totalCharges, hasJournalEntryToday: $hasJournalEntryToday, canBuyEntry: $canBuyEntry, fightHistory: $fightHistory, isFightHistoryLoading: $isFightHistoryLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ArenaBlocStateCopyWith<$Res> implements $ArenaBlocStateCopyWith<$Res> {
  factory _$ArenaBlocStateCopyWith(_ArenaBlocState value, $Res Function(_ArenaBlocState) _then) = __$ArenaBlocStateCopyWithImpl;
@override @useResult
$Res call({
 ArenaBlocPhase phase, int availableCharges, int totalCharges, bool hasJournalEntryToday, bool canBuyEntry, List<ArenaFightHistoryEntry> fightHistory, bool isFightHistoryLoading, String? errorMessage
});




}
/// @nodoc
class __$ArenaBlocStateCopyWithImpl<$Res>
    implements _$ArenaBlocStateCopyWith<$Res> {
  __$ArenaBlocStateCopyWithImpl(this._self, this._then);

  final _ArenaBlocState _self;
  final $Res Function(_ArenaBlocState) _then;

/// Create a copy of ArenaBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? availableCharges = null,Object? totalCharges = null,Object? hasJournalEntryToday = null,Object? canBuyEntry = null,Object? fightHistory = null,Object? isFightHistoryLoading = null,Object? errorMessage = freezed,}) {
  return _then(_ArenaBlocState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ArenaBlocPhase,availableCharges: null == availableCharges ? _self.availableCharges : availableCharges // ignore: cast_nullable_to_non_nullable
as int,totalCharges: null == totalCharges ? _self.totalCharges : totalCharges // ignore: cast_nullable_to_non_nullable
as int,hasJournalEntryToday: null == hasJournalEntryToday ? _self.hasJournalEntryToday : hasJournalEntryToday // ignore: cast_nullable_to_non_nullable
as bool,canBuyEntry: null == canBuyEntry ? _self.canBuyEntry : canBuyEntry // ignore: cast_nullable_to_non_nullable
as bool,fightHistory: null == fightHistory ? _self._fightHistory : fightHistory // ignore: cast_nullable_to_non_nullable
as List<ArenaFightHistoryEntry>,isFightHistoryLoading: null == isFightHistoryLoading ? _self.isFightHistoryLoading : isFightHistoryLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
