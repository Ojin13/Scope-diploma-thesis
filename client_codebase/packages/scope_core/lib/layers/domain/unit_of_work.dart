// Atomic DB transactions for domain use cases, without a direct dependency
// on the DB layer.
// ignore: one_member_abstracts
abstract class UnitOfWork {
  // If action throws, all changes roll back.
  Future<T> transaction<T>(Future<T> Function() action);
}
