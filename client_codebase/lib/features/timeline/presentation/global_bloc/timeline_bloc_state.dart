part of 'timeline_bloc.dart';

@freezed
sealed class TimelineBlocState with _$TimelineBlocState {
  const factory TimelineBlocState({required TimelineData timelineData}) =
      _TimelineBlocState;
}
