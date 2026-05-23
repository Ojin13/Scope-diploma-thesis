// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analyze_journal_entry_stats_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnalyzeJournalEntryStatsRequestDto {

 String get headline; String get content;
/// Create a copy of AnalyzeJournalEntryStatsRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyzeJournalEntryStatsRequestDtoCopyWith<AnalyzeJournalEntryStatsRequestDto> get copyWith => _$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl<AnalyzeJournalEntryStatsRequestDto>(this as AnalyzeJournalEntryStatsRequestDto, _$identity);

  /// Serializes this AnalyzeJournalEntryStatsRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyzeJournalEntryStatsRequestDto&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,content);

@override
String toString() {
  return 'AnalyzeJournalEntryStatsRequestDto(headline: $headline, content: $content)';
}


}

/// @nodoc
abstract mixin class $AnalyzeJournalEntryStatsRequestDtoCopyWith<$Res>  {
  factory $AnalyzeJournalEntryStatsRequestDtoCopyWith(AnalyzeJournalEntryStatsRequestDto value, $Res Function(AnalyzeJournalEntryStatsRequestDto) _then) = _$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl;
@useResult
$Res call({
 String headline, String content
});




}
/// @nodoc
class _$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl<$Res>
    implements $AnalyzeJournalEntryStatsRequestDtoCopyWith<$Res> {
  _$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl(this._self, this._then);

  final AnalyzeJournalEntryStatsRequestDto _self;
  final $Res Function(AnalyzeJournalEntryStatsRequestDto) _then;

/// Create a copy of AnalyzeJournalEntryStatsRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? headline = null,Object? content = null,}) {
  return _then(_self.copyWith(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalyzeJournalEntryStatsRequestDto].
extension AnalyzeJournalEntryStatsRequestDtoPatterns on AnalyzeJournalEntryStatsRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalyzeJournalEntryStatsRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalyzeJournalEntryStatsRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalyzeJournalEntryStatsRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String headline,  String content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto() when $default != null:
return $default(_that.headline,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String headline,  String content)  $default,) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto():
return $default(_that.headline,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String headline,  String content)?  $default,) {final _that = this;
switch (_that) {
case _AnalyzeJournalEntryStatsRequestDto() when $default != null:
return $default(_that.headline,_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalyzeJournalEntryStatsRequestDto implements AnalyzeJournalEntryStatsRequestDto {
  const _AnalyzeJournalEntryStatsRequestDto({required this.headline, required this.content});
  factory _AnalyzeJournalEntryStatsRequestDto.fromJson(Map<String, dynamic> json) => _$AnalyzeJournalEntryStatsRequestDtoFromJson(json);

@override final  String headline;
@override final  String content;

/// Create a copy of AnalyzeJournalEntryStatsRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyzeJournalEntryStatsRequestDtoCopyWith<_AnalyzeJournalEntryStatsRequestDto> get copyWith => __$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl<_AnalyzeJournalEntryStatsRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalyzeJournalEntryStatsRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyzeJournalEntryStatsRequestDto&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,headline,content);

@override
String toString() {
  return 'AnalyzeJournalEntryStatsRequestDto(headline: $headline, content: $content)';
}


}

/// @nodoc
abstract mixin class _$AnalyzeJournalEntryStatsRequestDtoCopyWith<$Res> implements $AnalyzeJournalEntryStatsRequestDtoCopyWith<$Res> {
  factory _$AnalyzeJournalEntryStatsRequestDtoCopyWith(_AnalyzeJournalEntryStatsRequestDto value, $Res Function(_AnalyzeJournalEntryStatsRequestDto) _then) = __$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String headline, String content
});




}
/// @nodoc
class __$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl<$Res>
    implements _$AnalyzeJournalEntryStatsRequestDtoCopyWith<$Res> {
  __$AnalyzeJournalEntryStatsRequestDtoCopyWithImpl(this._self, this._then);

  final _AnalyzeJournalEntryStatsRequestDto _self;
  final $Res Function(_AnalyzeJournalEntryStatsRequestDto) _then;

/// Create a copy of AnalyzeJournalEntryStatsRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? headline = null,Object? content = null,}) {
  return _then(_AnalyzeJournalEntryStatsRequestDto(
headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
