part of 'whats_new_bloc.dart';

@freezed
sealed class WhatsNewBlocEvent with _$WhatsNewBlocEvent {
  const factory WhatsNewBlocEvent.load() = _Load;
  const factory WhatsNewBlocEvent.markAsSeen() = _MarkAsSeen;
}
