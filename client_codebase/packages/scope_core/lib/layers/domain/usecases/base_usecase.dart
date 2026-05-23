import 'package:scope_core/scope_core.dart';

// Base contract for async use cases.
// ignore: one_member_abstracts
abstract class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

// Base contract for sync use cases.
// ignore: one_member_abstracts
abstract class SyncUseCase<T, Params> {
  Result<T> call(Params params);
}

class NoParams {}
