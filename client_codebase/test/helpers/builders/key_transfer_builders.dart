import 'package:scope_core/layers/data/remote/dto/key_transfer/create_key_transfer_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/key_transfer/validate_key_transfer_response_dto.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_qr_data.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_reason.dart';

class KeyTransferPayloadBuilder {
  int _version = 1;
  String _token = 'test-token';
  String _salt = 'test-salt-base64';
  String _encryptedKey = 'test-encrypted-key-base64';

  KeyTransferPayloadBuilder withVersion(int version) {
    _version = version;
    return this;
  }

  KeyTransferPayloadBuilder withToken(String token) {
    _token = token;
    return this;
  }

  KeyTransferPayloadBuilder withSalt(String salt) {
    _salt = salt;
    return this;
  }

  KeyTransferPayloadBuilder withEncryptedKey(String encryptedKey) {
    _encryptedKey = encryptedKey;
    return this;
  }

  KeyTransferPayload build() => KeyTransferPayload(
    version: _version,
    token: _token,
    salt: _salt,
    encryptedKey: _encryptedKey,
  );
}

class KeyTransferQrDataBuilder {
  String _qrContent = '{"v":1,"t":"test-token","s":"salt","k":"key"}';
  String _pin = '123456';
  DateTime _expiresAt = DateTime(2025, 12, 31, 23, 59, 59);

  KeyTransferQrDataBuilder withQrContent(String qrContent) {
    _qrContent = qrContent;
    return this;
  }

  KeyTransferQrDataBuilder withPin(String pin) {
    _pin = pin;
    return this;
  }

  KeyTransferQrDataBuilder withExpiresAt(DateTime expiresAt) {
    _expiresAt = expiresAt;
    return this;
  }

  KeyTransferQrData build() => KeyTransferQrData(
    qrContent: _qrContent,
    pin: _pin,
    expiresAt: _expiresAt,
  );
}

class CreateKeyTransferResponseDtoBuilder {
  String _token = 'server-token';
  DateTime _expiresAt = DateTime(2025, 12, 31, 23, 59, 59);

  CreateKeyTransferResponseDtoBuilder withToken(String token) {
    _token = token;
    return this;
  }

  CreateKeyTransferResponseDtoBuilder withExpiresAt(DateTime expiresAt) {
    _expiresAt = expiresAt;
    return this;
  }

  CreateKeyTransferResponseDto build() =>
      CreateKeyTransferResponseDto(token: _token, expiresAt: _expiresAt);
}

class ValidateKeyTransferResponseDtoBuilder {
  bool _valid = true;
  KeyTransferReason? _reason;
  DateTime? _expiresAt = DateTime(2025, 12, 31, 23, 59, 59);

  ValidateKeyTransferResponseDtoBuilder withValid({required bool valid}) {
    _valid = valid;
    return this;
  }

  ValidateKeyTransferResponseDtoBuilder withReason(KeyTransferReason? reason) {
    _reason = reason;
    return this;
  }

  ValidateKeyTransferResponseDtoBuilder withExpiresAt(DateTime? expiresAt) {
    _expiresAt = expiresAt;
    return this;
  }

  ValidateKeyTransferResponseDto build() => ValidateKeyTransferResponseDto(
    valid: _valid,
    reason: _reason,
    expiresAt: _expiresAt,
  );
}
