import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope_core/scope_core.dart';

abstract class UserEventRepository extends BaseRepository<UserEvent> {
  // hard delete, called after a successful sync
  Future<Result<void>> deleteByIds(List<String> ids);
}
