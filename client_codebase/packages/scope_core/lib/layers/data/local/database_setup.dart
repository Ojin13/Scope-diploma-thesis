import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:sqlcipher_flutter_libs/sqlcipher_flutter_libs.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart';

/// https://drift.simonbinder.eu/platforms/encryption
/// Applies SQLCipher setup for the current platform.
/// Must be called before opening the database.
Future<void> setupSqlCipher() async {
  if (Platform.isAndroid) {
    // Required for Android to load SQLCipher correctly on older versions
    await applyWorkaroundToOpenSqlCipherOnOldAndroidVersions();

    // Override the sqlite3 open function to use SQLCipher on Android
    open.overrideFor(OperatingSystem.android, openCipherOnAndroid);
  }
  // iOS and macOS use SQLCipher automatically when sqlcipher_flutter_libs
  // is included as a dependency - no additional setup needed
}

/// Verifies that SQLCipher is properly loaded by checking cipher_version pragma.
/// Throws StateError if SQLCipher is not loaded.
void verifySqlCipherLoaded(Database db) {
  final result = db.select('PRAGMA cipher_version;');
  if (result.isEmpty || result.first['cipher_version'] == null) {
    throw StateError(
      'SQLCipher failed to load. Database will not be encrypted. '
      'Check that sqlcipher_flutter_libs is properly configured.',
    );
  }
  final version = result.first['cipher_version'].toString();
  LoggerService.logDebug('SQLCipher version: $version');
}

/// Creates an encrypted database connection using SQLCipher.
///
/// [passphrase] - The encryption key (base64-encoded 256-bit key)
/// [dbPath] - Full path to the database file
QueryExecutor createEncryptedDatabaseConnection({
  required String passphrase,
  required String dbPath,
}) {
  // Capture the root isolate token before creating the background database.
  // This is required for platform channel communication in the background isolate.
  final token = RootIsolateToken.instance!;

  return NativeDatabase.createInBackground(
    File(dbPath),
    isolateSetup: () async {
      // Enable platform channel communication in the background isolate.
      // Required for the Android SQLCipher workaround which uses platform channels.
      // Must be called BEFORE setupSqlCipher() which uses platform channels.
      BackgroundIsolateBinaryMessenger.ensureInitialized(token);

      // Platform-specific SQLCipher setup in the database isolate
      await setupSqlCipher();
    },
    setup: (db) {
      // Verify SQLCipher is loaded
      verifySqlCipherLoaded(db);

      // Set the encryption key using PRAGMA key
      // The passphrase is passed as a string - SQLCipher will derive the key.
      db.execute("PRAGMA key = '$passphrase';");

      // Disable double-quoted string literals for SQL standard compliance.
      // This ensures "name" always refers to a column and 'name' is a string.
      db.config.doubleQuotedStringLiterals = false;

      // Verify the key works by attempting to access the database
      // This will fail with "SQLITE_NOTADB" if the key is wrong
      db.execute('SELECT count(*) FROM sqlite_master;');

      LoggerService.logDebug('Encrypted database connection established');
    },
  );
}

/// Gets the database file path for the given database name.
Future<String> getDatabasePath(String dbName) async {
  final directory = await getApplicationSupportDirectory();
  return p.join(directory.path, '$dbName.sqlite');
}
