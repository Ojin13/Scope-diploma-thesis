import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton()
class EncryptionService {
  EncryptionService(this._secureStorageRepository);
  final SecureStorageRepository _secureStorageRepository;

  static const int _keyLength = 32; // 256 bits
  static const int _nonceLength = 12; // 96 bits (GCM standard)

  // Uses Random.secure by default (OS entropy). Tests can swap it.
  static Random secureRandom = SecureRandom.fast;

  final AesGcm _aesGcm = AesGcm.with256bits();

  // Returns a base64-encoded 256-bit AES key.
  Future<String> createAesKey() async {
    final secretKey = await _aesGcm.newSecretKey();
    final keyBytes = await secretKey.extractBytes();
    return base64Encode(keyBytes);
  }

  // Base64-encoded 256-bit salt for PBKDF2. Generate once per user,
  // store alongside encrypted data, reuse when deriving the key again.
  String generateSalt() {
    final random = secureRandom;
    final saltBytes = Uint8List(32); // 256 bits
    for (var i = 0; i < saltBytes.length; i++) {
      saltBytes[i] = random.nextInt(256);
    }
    return base64Encode(saltBytes);
  }

  // Derives a 256-bit AES key from a recovery code via PBKDF2-HMAC-SHA256.
  // 600k iterations per OWASP 2023. Same salt + code must always produce
  // the same key, so store the salt alongside the encrypted data.
  Future<String> deriveKeyFromRecoveryCode(
    String recoveryCode,
    String salt,
  ) async {
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 600000,
      bits: _keyLength * 8,
    );

    final saltBytes = base64Decode(salt);
    final secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(utf8.encode(recoveryCode)),
      nonce: saltBytes,
    );

    final keyBytes = await secretKey.extractBytes();
    return base64Encode(keyBytes);
  }

  // Base64-encoded 96-bit nonce for GCM.
  String createNonce() {
    final nonceBytes = _aesGcm.newNonce();
    return base64Encode(nonceBytes);
  }

  // AES-256-GCM. Returns base64 of nonce + ciphertext + MAC tag.
  // Falls back to the stored key when customKey is not provided.
  Future<String> encrypt(String plainText, {String? customKey}) async {
    final String aesKey;
    if (customKey != null) {
      aesKey = customKey;
    } else {
      final keyResult = await _secureStorageRepository.getEncryptionKey();
      final storedKey = keyResult.getValue();
      if (storedKey == null) {
        throw Exception('Encryption key not found');
      }
      aesKey = storedKey;
    }

    final keyBytes = base64Decode(aesKey);
    final freshNonce = createNonce();
    final nonceBytes = base64Decode(freshNonce);

    if (keyBytes.length != _keyLength) {
      throw ArgumentError('AES key must be 256 bits (32 bytes)');
    }
    if (nonceBytes.length != _nonceLength) {
      throw ArgumentError('Nonce must be 96 bits (12 bytes)');
    }

    final secretKey = SecretKey(keyBytes);
    final plainBytes = utf8.encode(plainText);

    final secretBox = await _aesGcm.encrypt(
      plainBytes,
      secretKey: secretKey,
      nonce: nonceBytes,
    );

    // nonce + ciphertext + GCM auth tag
    final combined = Uint8List.fromList([
      ...secretBox.nonce,
      ...secretBox.cipherText,
      ...secretBox.mac.bytes,
    ]);

    return base64Encode(combined);
  }

  // Throws if the MAC check fails (data corrupted or tampered with).
  Future<String> decrypt(String encryptedText, {String? customKey}) async {
    final String aesKey;
    if (customKey != null) {
      aesKey = customKey;
    } else {
      final keyResult = await _secureStorageRepository.getEncryptionKey();
      final storedKey = keyResult.getValue();
      if (storedKey == null) {
        throw Exception('Encryption key not found');
      }
      aesKey = storedKey;
    }

    final keyBytes = base64Decode(aesKey);

    if (keyBytes.length != _keyLength) {
      throw ArgumentError('AES key must be 256 bits (32 bytes)');
    }

    final combined = base64Decode(encryptedText);

    // GCM MAC tag is 16 bytes.
    const macLength = 16;

    if (combined.length < _nonceLength + macLength) {
      throw ArgumentError('Invalid encrypted data format');
    }

    final nonceBytes = combined.sublist(0, _nonceLength);
    final cipherText = combined.sublist(
      _nonceLength,
      combined.length - macLength,
    );
    final mac = Mac(combined.sublist(combined.length - macLength));

    final secretBox = SecretBox(cipherText, nonce: nonceBytes, mac: mac);

    final secretKey = SecretKey(keyBytes);

    try {
      final decryptedBytes = await _aesGcm.decrypt(
        secretBox,
        secretKey: secretKey,
      );
      return utf8.decode(decryptedBytes);
    } on Exception catch (_) {
      throw Exception(
        'Decryption failed: Data may be corrupted or tampered with',
      );
    }
  }

  String generateRecoveryCode() {
    // Format: xxxx-xxxx-xxxx-xxxx, alphanumeric mixed case.
    const length = 16;
    const chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final random = secureRandom;
    final codeChars = List.generate(length, (index) {
      final randomIndex = random.nextInt(chars.length);
      return chars[randomIndex];
    });
    final code = codeChars.join();
    final formattedCode = StringBuffer();
    for (var i = 0; i < code.length; i++) {
      formattedCode.write(code[i]);
      if ((i + 1) % 4 == 0 && i != code.length - 1) {
        formattedCode.write('-');
      }
    }

    return formattedCode.toString();
  }

  Future<String> encryptEncryptionKeyWithRecoveryCode(
    String recoveryCode,
    String encryptionKey,
  ) async {
    final freshSalt = generateSalt();
    final keyDerivedFromRecoveryCode = await deriveKeyFromRecoveryCode(
      recoveryCode,
      freshSalt,
    );

    final result = await encrypt(
      encryptionKey,
      customKey: keyDerivedFromRecoveryCode,
    );

    return '$freshSalt.$result';
  }

  Future<String> decryptEncryptionKeyWithRecoveryCode(
    String encryptedKeyWithSalt,
    String recoveryCode,
  ) async {
    final parts = encryptedKeyWithSalt.split('.');
    if (parts.length != 2) {
      throw ArgumentError('Invalid format for encrypted key with salt');
    }
    final salt = parts[0];
    final encryptedKey = parts[1];

    final keyDerivedFromRecoveryCode = await deriveKeyFromRecoveryCode(
      recoveryCode,
      salt,
    );

    final decryptedKey = await decrypt(
      encryptedKey,
      customKey: keyDerivedFromRecoveryCode,
    );

    return decryptedKey;
  }

  // QR-based key transfer

  // Random 6-digit PIN shown on the source device, typed on the target.
  String generateTransferPin() {
    final random = secureRandom;
    final pin = List.generate(6, (_) => random.nextInt(10)).join();
    return pin;
  }

  // Same iteration count as the recovery-code path for consistency.
  Future<String> deriveKeyFromPin(String pin, String salt) async {
    return deriveKeyFromRecoveryCode(pin, salt);
  }

  // Builds the payload that gets JSON-encoded into the QR code.
  // Caller provides the server-generated transfer token.
  Future<KeyTransferPayload> createTransferPayload({
    required String token,
    required String pin,
  }) async {
    final salt = generateSalt();

    final keyResult = await _secureStorageRepository.getEncryptionKey();
    final mainKey = keyResult.getValue();
    if (mainKey == null) {
      throw Exception('No encryption key to transfer');
    }

    final tempKey = await deriveKeyFromPin(pin, salt);

    final encryptedKey = await encrypt(mainKey, customKey: tempKey);

    return KeyTransferPayload(
      version: 1,
      token: token,
      salt: salt,
      encryptedKey: encryptedKey,
    );
  }

  // Token validation happens separately via API.
  Future<Result<String>> decryptKeyFromPayload({
    required KeyTransferPayload payload,
    required String pin,
  }) async {
    try {
      if (payload.version != 1) {
        return const Failure('Unsupported QR format version');
      }

      final tempKey = await deriveKeyFromPin(pin, payload.salt);

      final mainKey = await decrypt(payload.encryptedKey, customKey: tempKey);

      return Success(mainKey);
    } on Exception catch (_) {
      return const Failure('Invalid PIN or corrupted QR code');
    }
  }

  // Returns null if parsing fails.
  KeyTransferPayload? parseQrContent(String qrContent) {
    try {
      final json = jsonDecode(qrContent) as Map<String, dynamic>;
      return KeyTransferPayload.fromJson(json);
    } on Exception catch (_) {
      return null;
    }
  }

  // OAuth nonce helpers for Apple Sign In

  // Apple Sign In needs the raw nonce on the Firebase side and its SHA256
  // hash on the Apple side to prevent replay.
  static String generateOAuthNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = secureRandom;
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  static String sha256ofString(String input) {
    return crypto.sha256.convert(utf8.encode(input)).toString();
  }
}
