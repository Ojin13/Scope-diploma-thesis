import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_creation_dto.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_update_dto.dart';
import 'package:scope/features/journal/presentation/pages/guided_journal_entry_page/guided_journal_entry_page.dart';
import 'package:scope/features/journal/presentation/utils/guided_content_parser.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';

part 'guided_journal_entry_bloc.freezed.dart';
part 'guided_journal_entry_bloc_event.dart';
part 'guided_journal_entry_bloc_state.dart';

@injectable
class GuidedJournalEntryBloc
    extends Bloc<GuidedJournalEntryBlocEvent, GuidedJournalEntryBlocState> {
  GuidedJournalEntryBloc({
    required JournalEntryFacade facade,
    required SnackBarService snackBarService,
    @factoryParam required GuidedJournalEntryPageParams params,
  }) : _facade = facade,
       _snackBarService = snackBarService,
       _goalId = params.goalId,
       _purpose = params.purpose,
       super(
         GuidedJournalEntryBlocState(
           questionSet: params.questionSet,
           timePeriod: params.timePeriod,
           answers: List.filled(params.questionSet.questions.length, ''),
         ),
       ) {
    on<GuidedJournalEntryBlocEvent>(_onEvent);
  }
  final JournalEntryFacade _facade;
  final SnackBarService _snackBarService;
  final String? _goalId;
  final JournalEntryPurpose? _purpose;

  Future<void> _onEvent(
    GuidedJournalEntryBlocEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    await event.map(
      updateAnswer: (e) => _onUpdateAnswer(e, emit),
      nextQuestion: (e) => _onNextQuestion(e, emit),
      previousQuestion: (e) => _onPreviousQuestion(e, emit),
      saveEntry: (e) => _onSaveEntry(e, emit),
      loadExistingEntry: (e) => _onLoadExistingEntry(e, emit),
    );
  }

  Future<void> _onUpdateAnswer(
    _UpdateAnswerEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    final updatedAnswers = List<String>.from(state.answers);
    updatedAnswers[event.questionIndex] = event.answer;
    emit(state.copyWith(answers: updatedAnswers));
  }

  Future<void> _onNextQuestion(
    _NextQuestionEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    // last index is the summary step
    if (state.isOnSummaryStep) return;

    emit(state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1));
  }

  Future<void> _onPreviousQuestion(
    _PreviousQuestionEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    if (state.isFirstQuestion) return;

    emit(state.copyWith(currentQuestionIndex: state.currentQuestionIndex - 1));
  }

  Future<void> _onSaveEntry(
    _SaveEntryEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    emit(state.copyWith(status: GuidedJournalEntryStatus.loading));

    final content = GuidedContentParser.format(
      state.questionSet.questions,
      state.answers,
    );

    final headline = state.questionSet.name;

    if (state.isEditMode && state.existingEntry != null) {
      await _updateEntry(emit, headline: headline, content: content);
    } else {
      await _createEntry(emit, headline: headline, content: content);
    }
  }

  Future<void> _createEntry(
    Emitter<GuidedJournalEntryBlocState> emit, {
    required String headline,
    required String content,
  }) async {
    final dto = JournalEntryCreationDto(
      headline: headline,
      content: content,
      timePeriodType: state.timePeriod.timePeriodType,
      timePeriodValue: state.timePeriod.timeValue,
      guidedJournalQuestionSetId: state.questionSet.id,
      goalId: _goalId,
      purpose: _purpose ?? JournalEntryPurpose.normalWrite,
    );

    final result = await _facade.createJournalEntryUsecase(dto);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            status: GuidedJournalEntryStatus.success,
            createdEntryId: value,
          ),
        );
        _snackBarService.showSnackBar(
          message: 'Journal entry created successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        emit(state.copyWith(status: GuidedJournalEntryStatus.error));
        _snackBarService.showSnackBar(
          message: 'Failed to create journal entry. Please try again.',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _updateEntry(
    Emitter<GuidedJournalEntryBlocState> emit, {
    required String headline,
    required String content,
  }) async {
    final dto = JournalEntryUpdateDto(
      entry: state.existingEntry!,
      headline: headline,
      content: content,
    );

    final result = await _facade.updateJournalEntryUsecase(dto);

    switch (result) {
      case Success():
        emit(state.copyWith(status: GuidedJournalEntryStatus.success));
        _snackBarService.showSnackBar(
          message: 'Journal entry updated successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        emit(state.copyWith(status: GuidedJournalEntryStatus.error));
        _snackBarService.showSnackBar(
          message: 'Failed to update journal entry. Please try again.',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onLoadExistingEntry(
    _LoadExistingEntryEvent event,
    Emitter<GuidedJournalEntryBlocState> emit,
  ) async {
    emit(state.copyWith(status: GuidedJournalEntryStatus.loading));

    final result = await _facade.getJournalEntryByIdUsecase(event.entryId);

    switch (result) {
      case Success(:final value):
        final segments = GuidedContentParser.parse(value.content);
        final answers = List<String>.filled(
          state.questionSet.questions.length,
          '',
        );
        for (var i = 0; i < segments.length && i < answers.length; i++) {
          answers[i] = segments[i].answer;
        }
        emit(
          state.copyWith(
            isEditMode: true,
            existingEntry: value,
            answers: answers,
            originalAnswers: List<String>.unmodifiable(answers),
            status: GuidedJournalEntryStatus.idle,
          ),
        );
      case Failure():
        emit(state.copyWith(status: GuidedJournalEntryStatus.error));
        _snackBarService.showSnackBar(
          message: 'Failed to load journal entry. Please try again.',
          type: SnackBarType.error,
        );
    }
  }
}
