import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';

import '../../../generated_migrations/schema.dart';
import '../../../generated_migrations/schema_v1.dart' as v1;
import '../../../generated_migrations/schema_v2.dart' as v2;
import '../../../generated_migrations/schema_v3.dart' as v3;
import '../../../generated_migrations/schema_v4.dart' as v4;

void main() {
  late SchemaVerifier verifier;

  setUp(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  test('migrates users_table from v1 to v2 with correct schema', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase.forMigrationTest(connection);
    await verifier.migrateAndValidate(db, 2);
    await db.close();
  });

  test(
    'preserves v1 user data through migration and adds null lastResetAtUtc',
    () async {
      final schema = await verifier.schemaAt(1);
      final oldDb = v1.DatabaseAtV1(schema.newConnection());
      await oldDb
          .into(oldDb.usersTable)
          .insert(
            v1.UsersTableCompanion.insert(
              id: 'user-1',
              updatedAtUtc: '2026-01-01T00:00:00.000Z',
              userName: 'alice',
              isAnonymous: 0,
              email: 'alice@example.com',
              goldAmount: const Value(42),
            ),
          );
      await oldDb.close();

      final db = AppDatabase.forMigrationTest(schema.newConnection());
      await verifier.migrateAndValidate(db, 2);
      await db.close();

      final migratedDb = v2.DatabaseAtV2(schema.newConnection());
      final rows = await migratedDb.select(migratedDb.usersTable).get();
      expect(rows, hasLength(1));
      final user = rows.single;
      expect(user.id, 'user-1');
      expect(user.userName, 'alice');
      expect(user.email, 'alice@example.com');
      expect(user.goldAmount, 42);
      expect(user.lastResetAtUtc, equals(null));
      await migratedDb.close();
    },
  );

  test(
    'migrates habit_completion_logs_table from v2 to v3 with correct schema',
    () async {
      final connection = await verifier.startAt(2);
      final db = AppDatabase.forMigrationTest(connection);
      await verifier.migrateAndValidate(db, 3);
      await db.close();
    },
  );

  test(
    'migrates item_instances_table from v3 to v4 with correct schema',
    () async {
      final connection = await verifier.startAt(3);
      final db = AppDatabase.forMigrationTest(connection);
      await verifier.migrateAndValidate(db, 4);
      await db.close();
    },
  );

  test(
    'preserves v3 item instance data and adds null imageUrl on v4',
    () async {
      final schema = await verifier.schemaAt(3);
      final oldDb = v3.DatabaseAtV3(schema.newConnection());
      await oldDb
          .into(oldDb.usersTable)
          .insert(
            v3.UsersTableCompanion.insert(
              id: 'user-1',
              updatedAtUtc: '2026-01-01T00:00:00.000Z',
              userName: 'alice',
              isAnonymous: 0,
              email: 'alice@example.com',
            ),
          );
      await oldDb
          .into(oldDb.itemInstancesTable)
          .insert(
            v3.ItemInstancesTableCompanion.insert(
              id: 'item-1',
              updatedAtUtc: '2026-01-01T00:00:00.000Z',
              userId: 'user-1',
              name: 'Iron Sword',
              description: 'A sturdy blade',
              imagePath: 'lib/app/assets/images/items/knight-wep-1.png',
              itemType: 'weapon',
              baseStats: '{}',
              bonusStats: '{}',
              itemLevel: 1,
              rarity: 'common',
              buyPrice: const Value(50),
            ),
          );
      await oldDb.close();

      final db = AppDatabase.forMigrationTest(schema.newConnection());
      await verifier.migrateAndValidate(db, 4);
      await db.close();

      final migratedDb = v4.DatabaseAtV4(schema.newConnection());
      final rows = await migratedDb.select(migratedDb.itemInstancesTable).get();
      expect(rows, hasLength(1));
      final item = rows.single;
      expect(item.id, 'item-1');
      expect(item.name, 'Iron Sword');
      expect(item.imagePath, 'lib/app/assets/images/items/knight-wep-1.png');
      expect(item.imageUrl, equals(null));
      expect(item.buyPrice, 50);
      await migratedDb.close();
    },
  );
}
