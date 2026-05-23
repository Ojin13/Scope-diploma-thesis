import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/tasks/presentation/services/lifegrid_tutorial_preferences_service.dart';

part 'lifegrid_tutorial_cubit.freezed.dart';

enum LifegridTutorialStage { hidden, verticalScroll, horizontalSwipe }

@freezed
sealed class LifegridTutorialState with _$LifegridTutorialState {
  const factory LifegridTutorialState({
    @Default(LifegridTutorialStage.hidden) LifegridTutorialStage stage,
  }) = _LifegridTutorialState;
}

class LifegridTutorialCubit extends Cubit<LifegridTutorialState> {
  LifegridTutorialCubit({
    required LifegridTutorialPreferencesService preferencesService,
  }) : _preferencesService = preferencesService,
       super(const LifegridTutorialState()) {
    _checkAndShow();
  }

  final LifegridTutorialPreferencesService _preferencesService;

  Future<void> _checkAndShow() async {
    final alreadySeen = await _preferencesService.hasSeenLifegridTutorial();
    if (isClosed || alreadySeen) return;
    emit(
      const LifegridTutorialState(stage: LifegridTutorialStage.verticalScroll),
    );
  }

  void confirmCurrentStage() {
    switch (state.stage) {
      case LifegridTutorialStage.verticalScroll:
        emit(
          const LifegridTutorialState(
            stage: LifegridTutorialStage.horizontalSwipe,
          ),
        );
      case LifegridTutorialStage.horizontalSwipe:
        _preferencesService.markLifegridTutorialSeen();
        emit(const LifegridTutorialState());
      case LifegridTutorialStage.hidden:
        break;
    }
  }
}
