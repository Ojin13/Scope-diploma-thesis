import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetQuestionSetByIdUsecase {
  GetQuestionSetByIdUsecase(this._repository);

  final GuidedJournalQuestionSetRepository _repository;

  Future<Result<GuidedJournalQuestionSet>> call(String questionSetId) async {
    try {
      final streamResult = _repository.getStreamById(questionSetId);
      switch (streamResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get question set stream for $questionSetId',
            message,
          );
          return Failure(message);
        case Success(:final value):
          final questionSet = await value.first;
          if (questionSet == null) {
            return const Failure('Question set not found');
          }
          return Success(questionSet);
      }
    } on Exception catch (e) {
      LoggerService.logError(
        'Exception getting question set by ID: $questionSetId',
        e.toString(),
      );
      return Failure(e.toString());
    }
  }
}
