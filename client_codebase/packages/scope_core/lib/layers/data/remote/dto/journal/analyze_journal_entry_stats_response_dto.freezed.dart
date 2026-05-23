// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analyze_journal_entry_stats_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnalyzeJournalEntryStatsResponseDto {

 DateTime get aiAnalyzedAtUtc; JournalStatAnalysisOutcome get outcome; int get totalNetChange; int? get gainedStrength; int? get gainedIntelligence; int? get gainedSocial; int? get gainedVitality; int? get gainedClarity; int? get gainedCharisma; int? get gainedWillpower;
/// Create a copy of AnalyzeJournalEntryStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyzeJournalEntryStatsResponseDtoCopyWith<AnalyzeJournalEntryStatsResponseDto> get copyWith => _$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl<AnalyzeJournalEntryStatsResponseDto>(this as AnalyzeJournalEntryStatsResponseDto, _$identity);

  /// Serializes this AnalyzeJournalEntryStatsResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyzeJournalEntryStatsResponseDto&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.totalNetChange, totalNetChange) || other.totalNetChange == totalNetChange)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aiAnalyzedAtUtc,outcome,totalNetChange,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower);

@override
String toString() {
  return 'AnalyzeJournalEntryStatsResponseDto(aiAnalyzedAtUtc: $aiAnalyzedAtUtc, outcome: $outcome, totalNetChange: $totalNetChange, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower)';
}


}

/// @nodoc
abstract mixin class $AnalyzeJournalEntryStatsResponseDtoCopyWith<$Res>  {
  factory $AnalyzeJournalEntryStatsResponseDtoCopyWith(AnalyzeJournalEntryStatsResponseDto value, $Res Function(AnalyzeJournalEntryStatsResponseDto) _then) = _$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl;
@useResult
$Res call({
 DateTime aiAnalyzedAtUtc, JournalStatAnalysisOutcome outcome, int totalNetChange, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower
});




}
/// @nodoc
class _$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl<$Res>
    implements $AnalyzeJournalEntryStatsResponseDtoCopyWith<$Res> {
  _$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl(this._self, this._then);

  final AnalyzeJournalEntryStatsResponseDto _self;
  final $Res Function(AnalyzeJournalEntryStatsResponseDto) _then;

/// Create a copy of AnalyzeJournalEntryStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aiAnalyzedAtUtc = null,Object? outcome = null,Object? totalNetChange = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,}) {
  return _then(_self.copyWith(
aiAnalyzedAtUtc: null == aiAnalyzedAtUtc ? _self.aiAnalyzedAtUtc : aiAnalyzedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as JournalStatAnalysisOutcome,totalNetChange: null == totalNetChange ? _self.totalNetChange : totalNetChange // ignore: cast_nullable_to_non_nullable
as int,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalyzeJournalEntryStatsResponseDto].
extension AnalyzeJournalEntryStatsResponseDtoPatterns on AnalyzeJournalEntryStatsResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalyzeJournalEntryStatsResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalyzeJournalEntryStatsResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalyzeJournalEntryStatsResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime aiAnalyzedAtUtc,  JournalStatAnalysisOutcome outcome,  int totalNetChange,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto() when $default != null:
return $default(_that.aiAnalyzedAtUtc,_that.outcome,_that.totalNetChange,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime aiAnalyzedAtUtc,  JournalStatAnalysisOutcome outcome,  int totalNetChange,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower)  $default,) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto():
return $default(_that.aiAnalyzedAtUtc,_that.outcome,_that.totalNetChange,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime aiAnalyzedAtUtc,  JournalStatAnalysisOutcome outcome,  int totalNetChange,  int? gainedStrength,  int? gainedIntelligence,  int? gainedSocial,  int? gainedVitality,  int? gainedClarity,  int? gainedCharisma,  int? gainedWillpower)?  $default,) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsResponseDto() when $default != null:
return $default(_that.aiAnalyzedAtUtc,_that.outcome,_that.totalNetChange,_that.gainedStrength,_that.gainedIntelligence,_that.gainedSocial,_that.gainedVitality,_that.gainedClarity,_that.gainedCharisma,_that.gainedWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalyzeJournalEntryStatsResponseDto implements AnalyzeJournalEntryStatsResponseDto {
  const _AnalyzeJournalEntryStatsResponseDto({required this.aiAnalyzedAtUtc, required this.outcome, required this.totalNetChange, this.gainedStrength, this.gainedIntelligence, this.gainedSocial, this.gainedVitality, this.gainedClarity, this.gainedCharisma, this.gainedWillpower});
  factory _AnalyzeJournalEntryStatsResponseDto.fromJson(Map<String, dynamic> json) => _$AnalyzeJournalEntryStatsResponseDtoFromJson(json);

@override final  DateTime aiAnalyzedAtUtc;
@override final  JournalStatAnalysisOutcome outcome;
@override final  int totalNetChange;
@override final  int? gainedStrength;
@override final  int? gainedIntelligence;
@override final  int? gainedSocial;
@override final  int? gainedVitality;
@override final  int? gainedClarity;
@override final  int? gainedCharisma;
@override final  int? gainedWillpower;

/// Create a copy of AnalyzeJournalEntryStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyzeJournalEntryStatsResponseDtoCopyWith<_AnalyzeJournalEntryStatsResponseDto> get copyWith => __$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl<_AnalyzeJournalEntryStatsResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalyzeJournalEntryStatsResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyzeJournalEntryStatsResponseDto&&(identical(other.aiAnalyzedAtUtc, aiAnalyzedAtUtc) || other.aiAnalyzedAtUtc == aiAnalyzedAtUtc)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.totalNetChange, totalNetChange) || other.totalNetChange == totalNetChange)&&(identical(other.gainedStrength, gainedStrength) || other.gainedStrength == gainedStrength)&&(identical(other.gainedIntelligence, gainedIntelligence) || other.gainedIntelligence == gainedIntelligence)&&(identical(other.gainedSocial, gainedSocial) || other.gainedSocial == gainedSocial)&&(identical(other.gainedVitality, gainedVitality) || other.gainedVitality == gainedVitality)&&(identical(other.gainedClarity, gainedClarity) || other.gainedClarity == gainedClarity)&&(identical(other.gainedCharisma, gainedCharisma) || other.gainedCharisma == gainedCharisma)&&(identical(other.gainedWillpower, gainedWillpower) || other.gainedWillpower == gainedWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,aiAnalyzedAtUtc,outcome,totalNetChange,gainedStrength,gainedIntelligence,gainedSocial,gainedVitality,gainedClarity,gainedCharisma,gainedWillpower);

@override
String toString() {
  return 'AnalyzeJournalEntryStatsResponseDto(aiAnalyzedAtUtc: $aiAnalyzedAtUtc, outcome: $outcome, totalNetChange: $totalNetChange, gainedStrength: $gainedStrength, gainedIntelligence: $gainedIntelligence, gainedSocial: $gainedSocial, gainedVitality: $gainedVitality, gainedClarity: $gainedClarity, gainedCharisma: $gainedCharisma, gainedWillpower: $gainedWillpower)';
}


}

/// @nodoc
abstract mixin class _$AnalyzeJournalEntryStatsResponseDtoCopyWith<$Res> implements $AnalyzeJournalEntryStatsResponseDtoCopyWith<$Res> {
  factory _$AnalyzeJournalEntryStatsResponseDtoCopyWith(_AnalyzeJournalEntryStatsResponseDto value, $Res Function(_AnalyzeJournalEntryStatsResponseDto) _then) = __$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime aiAnalyzedAtUtc, JournalStatAnalysisOutcome outcome, int totalNetChange, int? gainedStrength, int? gainedIntelligence, int? gainedSocial, int? gainedVitality, int? gainedClarity, int? gainedCharisma, int? gainedWillpower
});




}
/// @nodoc
class __$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl<$Res>
    implements _$AnalyzeJournalEntryStatsResponseDtoCopyWith<$Res> {
  __$AnalyzeJournalEntryStatsResponseDtoCopyWithImpl(this._self, this._then);

  final _AnalyzeJournalEntryStatsResponseDto _self;
  final $Res Function(_AnalyzeJournalEntryStatsResponseDto) _then;

/// Create a copy of AnalyzeJournalEntryStatsResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aiAnalyzedAtUtc = null,Object? outcome = null,Object? totalNetChange = null,Object? gainedStrength = freezed,Object? gainedIntelligence = freezed,Object? gainedSocial = freezed,Object? gainedVitality = freezed,Object? gainedClarity = freezed,Object? gainedCharisma = freezed,Object? gainedWillpower = freezed,}) {
  return _then(_AnalyzeJournalEntryStatsResponseDto(
aiAnalyzedAtUtc: null == aiAnalyzedAtUtc ? _self.aiAnalyzedAtUtc : aiAnalyzedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as JournalStatAnalysisOutcome,totalNetChange: null == totalNetChange ? _self.totalNetChange : totalNetChange // ignore: cast_nullable_to_non_nullable
as int,gainedStrength: freezed == gainedStrength ? _self.gainedStrength : gainedStrength // ignore: cast_nullable_to_non_nullable
as int?,gainedIntelligence: freezed == gainedIntelligence ? _self.gainedIntelligence : gainedIntelligence // ignore: cast_nullable_to_non_nullable
as int?,gainedSocial: freezed == gainedSocial ? _self.gainedSocial : gainedSocial // ignore: cast_nullable_to_non_nullable
as int?,gainedVitality: freezed == gainedVitality ? _self.gainedVitality : gainedVitality // ignore: cast_nullable_to_non_nullable
as int?,gainedClarity: freezed == gainedClarity ? _self.gainedClarity : gainedClarity // ignore: cast_nullable_to_non_nullable
as int?,gainedCharisma: freezed == gainedCharisma ? _self.gainedCharisma : gainedCharisma // ignore: cast_nullable_to_non_nullable
as int?,gainedWillpower: freezed == gainedWillpower ? _self.gainedWillpower : gainedWillpower // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
