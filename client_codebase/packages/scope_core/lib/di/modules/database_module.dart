import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/database_setup.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/services/crashlytics/crashlytics_service.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';
import 'package:sqlite3/sqlite3.dart';

/// SQLite result code returned when the file cannot be read as a SQLite
/// database. With SQLCipher this fires for: wrong passphrase, corrupted file
/// header (HMAC check fail), partially-written header, or a non-DB file at
/// the expected path. In all cases the on-disk data is unrecoverable and the
/// only remedy is to wipe and re-sync from the server.
/// https://www.thecodeside.com/2020/09/14/android-auto-backup-keystore-encryption-broken-heart-love-story/
const int _sqliteNotADb = 26;

const String _dbName = 'scope_db';

@module
abstract class DatabaseModule {
  /// Provides the encrypted AppDatabase instance.
  /// This is registered as a singleton and created asynchronously.
  ///
  /// The initialization process:
  /// 1. Gets or creates the database passphrase.
  /// 2. Opens the encrypted database and validates it with a trivial query
  ///    (SQLCipher setup happens inside the background isolate).
  /// 3. On SQLITE_NOTADB, wipes the local DB file + passphrase and retries
  ///    once before giving up and reporting a fatal failure.

  // @preResolve Indicates async singleton - without it get it would return
  // Future<AppDatabase> not AppDatabase
  @preResolve
  @singleton
  Future<AppDatabase> provideDatabase(
    SecureStorageRepository secureStorageRepository,
    EncryptionService encryptionService,
    CrashlyticsService crashlyticsService,
  ) async {
    // Reuse preserved instance during app reset (logout/account deletion)
    // to avoid creating a duplicate encrypted database connection.
    final preserved = AppDatabase.consumePreserved();
    if (preserved != null) {
      LoggerService.logDebug('Reusing preserved database instance');
      return preserved;
    }

    LoggerService.logDebug('Initializing encrypted database...');

    try {
      return await _openWithRecovery(
        secureStorageRepository,
        encryptionService,
        crashlyticsService,
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'CRITICAL: Failed to initialize database';
      LoggerService.logError(msg, e, stackTrace);

      // Database failure is CRITICAL - send to Crashlytics
      await crashlyticsService.recordError(
        e,
        stackTrace,
        reason: msg,
        fatal: true,
      );

      // Re-throw to prevent app from starting with broken database
      rethrow;
    }
  }

  /// Opens the encrypted database and forces an early validation query so
  /// SQLCipher setup errors surface synchronously. Drift otherwise opens
  /// lazily on the first DAO query, where a setup failure becomes an
  /// uncaught async crash.
  ///
  /// On [_sqliteNotADb] the local DB file and passphrase are wiped and the
  /// open is retried once. [alreadyRecovered] prevents infinite recursion.
  Future<AppDatabase> _openWithRecovery(
    SecureStorageRepository secureStorageRepository,
    EncryptionService encryptionService,
    CrashlyticsService crashlyticsService, {
    bool alreadyRecovered = false,
  }) async {
    final passphrase = await _getOrCreatePassphrase(
      secureStorageRepository,
      encryptionService,
      crashlyticsService,
    );

    LoggerService.logDebug('Opening encrypted database connection...');
    final db = await AppDatabase.openOrCreate(
      passphrase: passphrase,
    );

    try {
      // Force the background isolate to actually open the file so any
      // SQLCipher setup error throws here rather than on the first DAO query.
      await db.customSelect('SELECT 1').get();
      return db;
    } on SqliteException catch (e, stackTrace) {
      if (e.resultCode == _sqliteNotADb && !alreadyRecovered) {
        await _recoverFromNotADb(
          db: db,
          error: e,
          stackTrace: stackTrace,
          secureStorageRepository: secureStorageRepository,
          crashlyticsService: crashlyticsService,
        );
        return _openWithRecovery(
          secureStorageRepository,
          encryptionService,
          crashlyticsService,
          alreadyRecovered: true,
        );
      }
      rethrow;
    }
  }

  /// Closes the broken connection, wipes the DB file + passphrase, and
  /// records a non-fatal Crashlytics event with diagnostic metadata.
  /// The master encryption key and HMAC key are left untouched - the
  /// existing EncryptionKeyStatus flow handles those post re-auth.
  Future<void> _recoverFromNotADb({
    required AppDatabase db,
    required SqliteException error,
    required StackTrace stackTrace,
    required SecureStorageRepository secureStorageRepository,
    required CrashlyticsService crashlyticsService,
  }) async {
    final dbPath = await getDatabasePath(_dbName);
    final dbFile = File(dbPath);
    final fileExisted = dbFile.existsSync();
    final fileSizeBytes = fileExisted ? dbFile.lengthSync() : 0;

    LoggerService.logWarning(
      'SQLITE_NOTADB on DB open - wiping local DB and retrying. '
      'fileExisted=$fileExisted sizeBytes=$fileSizeBytes',
    );

    await crashlyticsService.recordError(
      error,
      stackTrace,
      reason:
          'db.recovery.notadb: wiping local DB after SQLITE_NOTADB. '
          'fileExisted=$fileExisted sizeBytes=$fileSizeBytes',
    );

    // Close on an already-failed connection may itself throw - expected.
    try {
      await db.close();
    } on Exception catch (e) {
      LoggerService.logDebug(
        'Close threw on broken DB connection (expected): ${e.runtimeType}',
      );
    }

    await _wipeLocalDatabase(secureStorageRepository, dbPath);
  }

  /// Deletes the DB file and its WAL/SHM/journal sidecars, then removes the
  /// mismatched passphrase so the next open regenerates a fresh one.
  ///
  /// The main DB file is handled first and throws on failure: if it can't be
  /// removed, wiping the passphrase would leave an undecryptable file behind
  /// and prevent self-healing on the next launch. Sidecars and the passphrase
  /// are only touched once the main file is confirmed gone.
  Future<void> _wipeLocalDatabase(
    SecureStorageRepository secureStorageRepository,
    String dbPath,
  ) async {
    final mainFile = File(dbPath);
    try {
      if (mainFile.existsSync()) {
        await mainFile.delete();
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to delete main DB file during recovery: ${mainFile.path}',
        e,
        stackTrace,
      );
      if (mainFile.existsSync()) {
        throw Exception(
          'Cannot recover: main DB file still present after delete attempt',
        );
      }
    }

    for (final suffix in const ['-wal', '-shm', '-journal']) {
      final file = File('$dbPath$suffix');
      try {
        if (file.existsSync()) {
          await file.delete();
        }
      } on Exception catch (e, stackTrace) {
        LoggerService.logError(
          'Failed to delete DB sidecar during recovery: ${file.path}',
          e,
          stackTrace,
        );
      }
    }

    final deleteResult = await secureStorageRepository
        .deleteDatabasePassphrase();
    if (deleteResult case Failure(:final message)) {
      LoggerService.logWarning(
        'Failed to delete old DB passphrase during recovery: $message',
      );
    }
  }

  /// Gets existing passphrase or creates a new one using EncryptionService.
  Future<String> _getOrCreatePassphrase(
    SecureStorageRepository secureStorageRepository,
    EncryptionService encryptionService,
    CrashlyticsService crashlyticsService,
  ) async {
    try {
      // Try to get existing passphrase
      final existingResult = await secureStorageRepository
          .getDatabasePassphrase();

      if (existingResult case Success(:final value)) {
        LoggerService.logDebug('Retrieved existing database passphrase');
        return value;
      }

      // Create a new passphrase
      LoggerService.logDebug('Generating new database passphrase...');
      final newPassphrase = await encryptionService.createAesKey();

      // Save the passphrase
      final saveResult = await secureStorageRepository.setDatabasePassphrase(
        newPassphrase,
      );

      switch (saveResult) {
        case Success():
          LoggerService.logDebug('Database passphrase saved successfully');
          return newPassphrase;
        case Failure(:final message):
          throw Exception('Failed to save database passphrase: $message');
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'CRITICAL: Failed to get or create database passphrase';
      LoggerService.logError(msg, e, stackTrace);

      await crashlyticsService.recordError(
        e,
        stackTrace,
        reason: msg,
        fatal: true,
      );

      rethrow;
    }
  }
}
