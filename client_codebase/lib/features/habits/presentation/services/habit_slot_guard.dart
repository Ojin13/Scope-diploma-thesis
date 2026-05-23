import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/global_bloc/auth_bloc.dart';
import 'package:scope/features/habits/presentation/modals/habit_slot_limit_modal.dart';
import 'package:scope/features/habits/presentation/pages/habit_list_page/bloc/habit_timeline_bloc.dart';
import 'package:scope_core/services/experience_service.dart';

// shows the slot-limit modal and returns false when the user is capped
bool checkHabitSlotAndShowModal(BuildContext context) {
  final allHabits = context.read<HabitTimelineBloc>().state.allHabits;
  final currentUser = context.read<AuthBloc>().state.currentUser;
  final level = ExperienceService.calculateLevelFromExperience(
    currentUser?.expAmount ?? 0,
  );
  final limit = ExperienceService.getHabitSlotLimit(level);

  if (limit != null && allHabits.length >= limit) {
    final nextUnlockLevel = ExperienceService.getNextSlotUnlockLevel(level);
    HabitSlotLimitModal.show(
      currentCount: allHabits.length,
      maxSlots: limit,
      currentLevel: level,
      nextUnlockLevel: nextUnlockLevel,
    );
    return false;
  }
  return true;
}
