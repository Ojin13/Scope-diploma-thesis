import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';
import 'package:scope_core/layers/data/mappers/user_mapper.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';

class UserSourceFactory {
  static String dataSourceKey = 'users';
  static LocalDbDataSource<AppUser, UsersTableData> createSource(
    UserDao userDao,
  ) {
    return LocalDbDataSource<AppUser, UsersTableData>(
      localSourceDao: userDao as BaseDao<UsersTable, UsersTableData>,
      toEntity: UserMapper.toEntity,
      toDomain: UserMapper.toDomain,
      decryptFunction: (data) async => data,
      encryptFunction: (data) async => data,
      entityName: 'user',
    );
  }
}
