import 'package:freezed_annotation/freezed_annotation.dart';

part 'username_changed_event_payload.g.dart';
part 'username_changed_event_payload.freezed.dart';

@freezed
abstract class UsernameChangedEventPayload with _$UsernameChangedEventPayload {
  factory UsernameChangedEventPayload({
    required String username,
  }) = _UsernameChangedEventPayload;

  factory UsernameChangedEventPayload.fromJson(Map<String, dynamic> json) =>
      _$UsernameChangedEventPayloadFromJson(json);
}
