import 'package:freezed_annotation/freezed_annotation.dart';

part 'identity_attributes_updated_event_payload.g.dart';
part 'identity_attributes_updated_event_payload.freezed.dart';

@freezed
abstract class IdentityAttributesUpdatedEventPayload
    with _$IdentityAttributesUpdatedEventPayload {
  factory IdentityAttributesUpdatedEventPayload({
    required int armor,
    required int strength,
    required int intelligence,
    required int speed,
    required int luck,
    required int vitality,
  }) = _IdentityAttributesUpdatedEventPayload;

  factory IdentityAttributesUpdatedEventPayload.fromJson(
    Map<String, dynamic> json,
  ) => _$IdentityAttributesUpdatedEventPayloadFromJson(json);
}
