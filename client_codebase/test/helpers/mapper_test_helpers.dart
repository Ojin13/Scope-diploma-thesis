// Pass-through stubs so mapper round-trip tests don't depend on real AES.
Future<String> identityEncrypt(String plaintext) async => plaintext;
Future<String> identityDecrypt(String ciphertext) async => ciphertext;
