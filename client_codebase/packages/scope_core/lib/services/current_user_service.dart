import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;

class CurrentUserService {
  // Test override so integration tests can swap in a MockFirebaseAuth.
  @visibleForTesting
  static FirebaseAuth? testAuthOverride;

  static FirebaseAuth get _auth => testAuthOverride ?? FirebaseAuth.instance;

  // Use this when you cannot inject AuthRepository.
  static User getCurrentUserOrThrow() {
    final currentUser = getCurrentUserStatic();

    if (currentUser == null) {
      throw Exception('No user is currently logged in.');
    }

    return currentUser;
  }

  static User? getCurrentUserStatic() {
    return _auth.currentUser;
  }

  static Stream<String?> authStateChanges() {
    return _auth.authStateChanges().map((firebaseUser) {
      if (firebaseUser == null) {
        return null;
      }
      return firebaseUser.uid;
    });
  }
}
