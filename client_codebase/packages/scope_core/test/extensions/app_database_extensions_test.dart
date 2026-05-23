import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/extensions/app_database_extensions.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    LoggerService.isTestMode = true;
    database = AppDatabase.forTesting();
  });

  tearDown(() async {
    await database.close();
  });

  group('executeWithDeferredForeignKeys', () {
    test(
      'body returns Success → transaction commits, result is Success',
      () async {
        final result = await database.executeWithDeferredForeignKeys(() async {
          await database
              .into(database.timePeriodsTable)
              .insert(
                TimePeriodsTableCompanion.insert(
                  id: 'committed-row',
                  timeValue: DateTime.utc(2025, 6, 15),
                  timePeriodType: TimePeriodType.day,
                  createdAt: Value(DateTime(2025, 6, 15)),
                  updatedAtUtc: DateTime.utc(2025, 6, 15),
                ),
              );
          return const Success(null);
        });

        expect(result, isA<Success<void>>());

        final row = await (database.select(
          database.timePeriodsTable,
        )..where((t) => t.id.equals('committed-row'))).getSingleOrNull();
        expect(row, isNotNull);
      },
    );

    test(
      'body throws Exception → catch block returns Failure and transaction '
      'rolls back',
      () async {
        final result = await database.executeWithDeferredForeignKeys(() async {
          await database
              .into(database.timePeriodsTable)
              .insert(
                TimePeriodsTableCompanion.insert(
                  id: 'rolled-back-row',
                  timeValue: DateTime.utc(2025, 6, 15),
                  timePeriodType: TimePeriodType.day,
                  createdAt: Value(DateTime(2025, 6, 15)),
                  updatedAtUtc: DateTime.utc(2025, 6, 15),
                ),
              );
          throw Exception('boom');
        });

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Transaction with deferred foreign keys failed',
        );

        final row = await (database.select(
          database.timePeriodsTable,
        )..where((t) => t.id.equals('rolled-back-row'))).getSingleOrNull();
        expect(row, isNull);
      },
    );

    test(
      'deferred FK violation at commit → catch block returns Failure and '
      'transaction rolls back',
      () async {
        final result = await database.executeWithDeferredForeignKeys(() async {
          await database
              .into(database.tasksTable)
              .insert(
                TasksTableCompanion.insert(
                  id: 'orphan',
                  name: 'x',
                  description: 'y',
                  timePeriodId: 'nonexistent-tp',
                  userId: 'nonexistent-user',
                  updatedAtUtc: DateTime.utc(2025),
                ),
              );
          return const Success(null);
        });

        expect(result, isA<Failure<void>>());

        final row = await (database.select(
          database.tasksTable,
        )..where((t) => t.id.equals('orphan'))).getSingleOrNull();
        expect(row, isNull);
      },
    );

    test(
      'Error (not Exception) escapes the catch block - invariant check',
      () async {
        Future<void> run() async {
          await database.executeWithDeferredForeignKeys(() async {
            throw StateError('programmer bug');
          });
        }

        expect(run, throwsA(isA<StateError>()));
      },
    );
  });
}
