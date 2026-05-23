import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/journal/data/mappers/journal_entry_mapper.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/journal_entry_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entries_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class JournalEntrySourceFactory {
  static String dataSourceKey = 'journal_entries';

  static LocalDbDataSource<JournalEntry, JournalEntriesTableData> createSource(
    JournalEntryDao journalEntryDao,
  ) {
    return LocalDbDataSource<JournalEntry, JournalEntriesTableData>(
      localSourceDao:
          journalEntryDao
              as BaseDao<JournalEntriesTable, JournalEntriesTableData>,
      toEntity: JournalEntryMapper.toEntity,
      toDomain: JournalEntryMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'journal_entry',
    );
  }
}
