import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/services/habit_hp_calculation_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/utils/result.dart';

import 'helpers/habit_integration_test_harness.dart';

void main() {
  late HabitIntegrationTestHarness h;

  setUp(() async {
    h = HabitIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  test(
    'six-month journey: premade adoption → cross-unit → merge → reset',
    () async {
      h.advanceTo(DateTime(2026, 1, 1, 10));

      final kg = await h.unitById(DefaultDbData.unitKgId);

      final initial = await h.adoptPremade(
        chosenUnit: kg,
        chosenGoalUnit: kg,
        completionGoal: 2,
      );
      final habitId = initial.id;

      expect(
        initial.premadeHabitId,
        HabitIntegrationTestHarness.testPremadeHabitId,
        reason: 'Habit should be linked to the adopted premade',
      );
      expect(initial.habitIntervals, hasLength(1));
      expect(initial.habitIntervals.single.completionGoal, 2);
      expect(initial.habitIntervals.single.goalUnitId, kg.id);
      expect(initial.habitIntervals.single.habitUnitId, kg.id);

      final premadeAfterAdopt = await h.getPremadeHabit(
        HabitIntegrationTestHarness.testPremadeHabitId,
      );
      expect(premadeAfterAdopt?.numberOfUsers, 1);

      expect(initial.soldier, isNotNull, reason: 'Good habit spawns a soldier');
      expect(
        initial.hpPercentage,
        HabitHpCalculationService.initialHpValue,
        reason: 'Fresh habit starts at 85 HP',
      );

      await h.log(habit: await h.getHabit(habitId), value: 2, asUnit: kg);
      final afterJan1 = await h.getHabit(habitId);
      expect(
        afterJan1.completionLogs.where((l) => !l.isDeleted).length,
        1,
      );
      expect(await h.streakNow(habitId), 1);
      expect(
        afterJan1.hpPercentage,
        greaterThan(HabitHpCalculationService.initialHpValue),
        reason: 'A complete day heals HP above baseline',
      );

      // First log of the day grants XP.
      final jan1Log = afterJan1.completionLogs.single;
      expect(jan1Log.gainedExperience, greaterThan(0));

      for (var day = 2; day <= 3; day++) {
        h.advanceTo(DateTime(2026, 1, day, 10));
        await h.log(habit: await h.getHabit(habitId), value: 2, asUnit: kg);
      }
      expect(await h.streakNow(habitId), 3);

      // Double log on the same day. XP and stats only on the first one.
      h.advanceTo(DateTime(2026, 1, 4, 8));
      final jan4Log1 = await h.log(
        habit: await h.getHabit(habitId),
        value: 2,
        asUnit: kg,
      );
      expect(jan4Log1.gainedExperience, greaterThan(0));

      h.advanceTo(DateTime(2026, 1, 4, 16));
      final jan4Log2 = await h.log(
        habit: await h.getHabit(habitId),
        value: 2,
        asUnit: kg,
      );
      expect(
        jan4Log2.gainedExperience,
        0,
        reason: 'Second log on same day gets no XP (per-habit dedup)',
      );
      expect(jan4Log2.gainedStrength, isNull);
      expect(jan4Log2.gainedVitality, isNull);

      for (var day = 5; day <= 7; day++) {
        h.advanceTo(DateTime(2026, 1, day, 10));
        await h.log(habit: await h.getHabit(habitId), value: 2, asUnit: kg);
      }
      expect(await h.streakNow(habitId), 7);

      final afterWeek = await h.getHabit(habitId);
      expect(
        afterWeek.hpPercentage,
        greaterThanOrEqualTo(93),
        reason: 'A clean week heals HP substantially',
      );

      // Skip Jan 8. From Jan 9 it counts as a past show-day with no log.
      h.advanceTo(DateTime(2026, 1, 9, 8));
      final jan8Status = await h.statusForDay(habitId, DateTime(2026, 1, 8));
      expect(
        jan8Status.status.name,
        'missed',
        reason: 'Past show-day with no log is missed',
      );
      expect(
        await h.streakNow(habitId),
        0,
        reason: 'After a missed show day, streak resets to 0',
      );

      final afterSkip = await h.getHabit(habitId);
      expect(
        afterSkip.hpPercentage,
        lessThan(afterWeek.hpPercentage),
        reason: 'Missed show-day penalizes HP',
      );
      final hpAfterSkip = afterSkip.hpPercentage;

      await h.log(habit: await h.getHabit(habitId), value: 2, asUnit: kg);
      expect(await h.streakNow(habitId), 1);

      for (var day = 10; day <= 13; day++) {
        h.advanceTo(DateTime(2026, 1, day, 10));
        await h.log(habit: await h.getHabit(habitId), value: 2, asUnit: kg);
      }
      expect(await h.streakNow(habitId), 5);

      final afterRecovery = await h.getHabit(habitId);
      expect(
        afterRecovery.hpPercentage,
        greaterThan(hpAfterSkip),
        reason: 'Fresh completions heal HP back up',
      );

      expect(
        (await h.allIntervals(habitId)).length,
        1,
        reason: 'No interval edits yet; still one interval',
      );

      final grams = await h.unitById(DefaultDbData.unitGramId);
      final times = await h.unitById(DefaultDbData.unitTimesId);

      // Goal bump 2 to 5 kg per day with fromNowOn opens a new daily interval.
      h.advanceTo(DateTime(2026, 1, 14, 10));
      final preBumpHabit = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(preBumpHabit, fromNowOn: true, completionGoal: 5),
      );

      var intervals = await h.allIntervals(habitId);
      expect(intervals, hasLength(2), reason: 'Goal bump opens interval #2');
      final ivA = intervals.firstWhere((i) => i.endDate != null);
      final ivB = intervals.firstWhere((i) => i.endDate == null);
      expect(ivA.completionGoal, 2);
      expect(
        ivA.endDate!.isBefore(DateTime(2026, 1, 14)),
        isTrue,
        reason: 'Old daily interval ends before today',
      );
      expect(ivB.completionGoal, 5);
      expect(ivB.goalUnitId, kg.id);
      expect(ivB.habitUnitId, kg.id);

      await h.log(habit: await h.getHabit(habitId), value: 5, asUnit: kg);
      final jan14Status = await h.statusForDay(habitId, DateTime(2026, 1, 14));
      expect(jan14Status.currentCompletionsInInterval, 5);

      for (var day = 15; day <= 18; day++) {
        h.advanceTo(DateTime(2026, 1, day, 10));
        await h.log(habit: await h.getHabit(habitId), value: 5, asUnit: kg);
      }

      // Day to week switch on Monday: daily ends Jan 18, weekly starts Jan 19.
      h.advanceTo(DateTime(2026, 1, 19, 10));
      final preWeekHabit = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preWeekHabit,
          fromNowOn: true,
          goalIntervalType: GoalIntervalType.perWeek,
          completionGoal: 20,
        ),
      );

      intervals = await h.allIntervals(habitId);
      expect(intervals, hasLength(3), reason: 'day→week opens interval #3');
      final ivC = intervals.firstWhere((i) => i.endDate == null);
      expect(ivC.goalIntervalType, GoalIntervalType.perWeek);
      expect(ivC.completionGoal, 20);
      expect(ivC.goalUnitId, kg.id);
      expect(ivC.habitUnitId, kg.id);
      expect(ivC.startDate.day, 19);
      final ivB2 = intervals.firstWhere((i) => i.id == ivB.id);
      expect(ivB2.endDate, isNotNull);
      expect(ivB2.endDate!.day, 18);

      // Cross-unit log: 500 g + 300 g converts to 0.8 kg toward the 20 kg goal.
      h.advanceTo(DateTime(2026, 1, 22, 10));
      await h.log(habit: await h.getHabit(habitId), value: 500, asUnit: grams);
      await h.log(habit: await h.getHabit(habitId), value: 300, asUnit: grams);

      final jan22Status = await h.statusForDay(habitId, DateTime(2026, 1, 22));
      expect(
        jan22Status.currentCompletionsInInterval,
        closeTo(0.8, 1e-9),
        reason: '500 g + 300 g = 0.8 kg cross-unit toward kg goal',
      );

      // Incompatible-type log persists but contributes 0 to weight progress.
      h.advanceTo(DateTime(2026, 1, 25, 10));
      await h.log(habit: await h.getHabit(habitId), value: 1, asUnit: times);

      final jan25Status = await h.statusForDay(habitId, DateTime(2026, 1, 25));
      expect(
        jan25Status.currentCompletionsInInterval,
        closeTo(0.8, 1e-9),
        reason: 'Incompatible-type log contributes 0 to weight progress',
      );

      final habitAfterIncompat = await h.getHabit(habitId);
      final incompatLog = habitAfterIncompat.completionLogs
          .where((l) => l.unitId == times.id && !l.isDeleted)
          .toList();
      expect(
        incompatLog,
        hasLength(1),
        reason: 'Incompatible-unit log is persisted regardless',
      );

      // Flip both units kg to g, goal 20 to 20000.
      h.advanceTo(DateTime(2026, 1, 29, 10));
      final preFlipHabit = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preFlipHabit,
          fromNowOn: true,
          completionGoal: 20000,
          habitUnitChoice: ExistingHabitUnit(grams),
          goalUnitChoice: ExistingHabitUnit(grams),
        ),
      );

      intervals = await h.allIntervals(habitId);
      expect(
        intervals,
        hasLength(4),
        reason: 'Goal-unit flip on a mid-week weekly opens interval #4',
      );
      final ivD = intervals
          .where((i) => i.endDate == null)
          .reduce((a, b) => a.createdAt.isAfter(b.createdAt) ? a : b);
      expect(ivD.goalUnitId, grams.id);
      expect(ivD.habitUnitId, grams.id);
      expect(ivD.completionGoal, 20000);
      expect(ivD.goalIntervalType, GoalIntervalType.perWeek);

      final flippedHabit = await h.getHabit(habitId);
      expect(flippedHabit.habitUnit.id, grams.id);

      // Monday boundary: old weekly ends Feb 1, new starts Feb 2. habitUnit
      // and goalUnit propagate independently (cross-unit stays).
      h.advanceTo(DateTime(2026, 2, 2, 10));
      final preMondayFlip = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preMondayFlip,
          fromNowOn: true,
          habitUnitChoice: ExistingHabitUnit(kg),
          // goalUnitChoice left null so goal stays in grams.
        ),
      );

      intervals = await h.allIntervals(habitId);
      expect(
        intervals,
        hasLength(5),
        reason: 'Monday habit-unit flip opens interval #5',
      );

      final endedOnMonday = intervals.firstWhere((i) => i.id == ivD.id);
      expect(endedOnMonday.endDate, isNotNull);
      expect(
        endedOnMonday.endDate!.day,
        1,
        reason: 'Monday edge: weekly interval ends last Sunday (Feb 1)',
      );

      final ivE = intervals.firstWhere((i) => i.endDate == null);
      expect(ivE.habitUnitId, kg.id, reason: 'Log-unit flipped back to kg');
      expect(
        ivE.goalUnitId,
        grams.id,
        reason: 'Goal unit unchanged, cross-unit persists',
      );
      expect(ivE.completionGoal, 20000);
      expect(
        ivE.startDate.day,
        2,
        reason: 'Monday edge: new weekly starts this Monday (Feb 2)',
      );

      // Unlink should clear premade state but preserve intervals and logs.
      h.advanceTo(DateTime(2026, 2, 5, 10));

      final beforeUnlink = await h.getHabit(habitId);
      expect(
        beforeUnlink.premadeHabitId,
        HabitIntegrationTestHarness.testPremadeHabitId,
        reason: 'Sanity: still linked before unlink',
      );
      final preUnlinkIntervalIds = beforeUnlink.habitIntervals
          .map((i) => i.id)
          .toSet();
      final preUnlinkLogCount = beforeUnlink.completionLogs
          .where((l) => !l.isDeleted)
          .length;

      await h.unlinkPremade(beforeUnlink);

      final afterUnlink = await h.getHabit(habitId);
      expect(
        afterUnlink.premadeHabitId,
        isNull,
        reason: 'Unlink clears premadeHabitId',
      );
      expect(
        afterUnlink.isPublished,
        isFalse,
        reason: 'Unlink force-clears isPublished',
      );
      expect(
        afterUnlink.habitIntervals.map((i) => i.id).toSet(),
        preUnlinkIntervalIds,
        reason: 'Interval history preserved through unlink',
      );
      expect(
        afterUnlink.completionLogs.where((l) => !l.isDeleted).length,
        preUnlinkLogCount,
        reason: 'Completion logs preserved through unlink',
      );

      final premadeAfterUnlink = await h.getPremadeHabit(
        HabitIntegrationTestHarness.testPremadeHabitId,
      );
      expect(
        premadeAfterUnlink,
        isNull,
        reason: 'Premade local row deleted by unlink',
      );

      // Same-day double update triggers the merge path: first update opens
      // interval 6, second one reverts to interval 5's config so 5 is
      // reactivated, 6 is deleted, and logs reassign from 6 to 5.
      final preMerge = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preMerge,
          fromNowOn: true,
          completionGoal: 25,
          habitUnitChoice: ExistingHabitUnit(kg),
          goalUnitChoice: ExistingHabitUnit(kg),
        ),
      );

      expect(
        (await h.allIntervals(habitId)).length,
        6,
        reason: 'First update opens interval 6',
      );

      final preRevert = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preRevert,
          fromNowOn: true,
          completionGoal: 20000,
          goalUnitChoice: ExistingHabitUnit(grams),
        ),
      );

      final afterMerge = await h.allIntervals(habitId);
      expect(
        afterMerge.length,
        5,
        reason: 'Merge reactivates 5 and drops 6, back to 5 intervals',
      );
      final mergedActive = afterMerge.firstWhere((i) => i.id == ivE.id);
      expect(
        mergedActive.endDate,
        isNull,
        reason: 'Merge reactivates interval 5',
      );
      expect(mergedActive.habitUnitId, kg.id);
      expect(mergedActive.goalUnitId, grams.id);
      expect(mergedActive.completionGoal, 20000);

      // Edit a Jan 22 log from 500 g to 600 g, weekly progress bumps.
      h.advanceTo(DateTime(2026, 2, 10, 10));
      final habitPreEdit = await h.getHabit(habitId);
      final jan22Log500 = habitPreEdit.completionLogs.firstWhere(
        (l) =>
            !l.isDeleted &&
            l.logValue == 500 &&
            l.logTime.day == 22 &&
            l.logTime.month == 1,
      );
      await h.editLog(jan22Log500, newValue: 600);

      final jan22AfterEdit = await h.statusForDay(
        habitId,
        DateTime(2026, 1, 22),
      );
      expect(
        jan22AfterEdit.currentCompletionsInInterval,
        closeTo(0.9, 1e-9),
        reason: 'Edited log bumps weekly progress: 600g + 300g = 0.9 kg',
      );

      h.advanceTo(DateTime(2026, 2, 11, 10));
      final jan22Log600 = (await h.getHabit(habitId)).completionLogs.firstWhere(
        (l) =>
            !l.isDeleted &&
            l.logValue == 600 &&
            l.logTime.day == 22 &&
            l.logTime.month == 1,
      );
      await h.deleteLog(jan22Log600, isBadHabit: false);

      final jan22AfterDelete = await h.statusForDay(
        habitId,
        DateTime(2026, 1, 22),
      );
      expect(
        jan22AfterDelete.currentCompletionsInInterval,
        closeTo(0.3, 1e-9),
        reason: 'Deleting the 600g log leaves only the 300g log → 0.3 kg',
      );

      await h.undoDeleteLog(logId: jan22Log600.id, isBadHabit: false);
      final jan22AfterUndo = await h.statusForDay(
        habitId,
        DateTime(2026, 1, 22),
      );
      expect(
        jan22AfterUndo.currentCompletionsInInterval,
        closeTo(0.9, 1e-9),
        reason: 'Undo restores the log, progress back to 0.9 kg',
      );

      // Past-date log deducts gold and stamps the cost onto logPrice.
      h.advanceTo(DateTime(2026, 2, 20, 10));
      final preCostHabit = await h.getHabit(habitId);
      await h.log(
        habit: preCostHabit,
        value: 5000,
        asUnit: grams,
        at: DateTime(2026, 2, 19, 12),
      );

      // Only this past-date log triggers grantGold so far, must be negative.
      final grantGoldArgs = verify(
        () => h.mockUserRepository.grantGold(captureAny()),
      ).captured.cast<int>();
      expect(
        grantGoldArgs,
        isNotEmpty,
        reason: 'Past-date log must deduct gold',
      );
      expect(
        grantGoldArgs.any((g) => g < 0),
        isTrue,
        reason: 'Past-date cost deducts gold (negative delta)',
      );

      final pastLog = (await h.getHabit(habitId)).completionLogs.firstWhere(
        (l) =>
            !l.isDeleted &&
            l.logTime.day == 19 &&
            l.logTime.month == 2 &&
            l.logValue == 5000,
      );
      expect(pastLog.unitId, grams.id);
      expect(
        pastLog.logPrice,
        greaterThan(0),
        reason: 'Use-case stamps computed cost on the log row',
      );

      // Week to month on Sunday Mar 1: weekly ends Mar 1, monthly starts Mar 1.
      h.advanceTo(DateTime(2026, 3, 1, 10));
      final preWeekToMonth = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preWeekToMonth,
          fromNowOn: true,
          goalIntervalType: GoalIntervalType.perMonth,
          completionGoal: 50,
          habitUnitChoice: ExistingHabitUnit(kg),
          goalUnitChoice: ExistingHabitUnit(kg),
        ),
      );

      var phaseDIntervals = await h.allIntervals(habitId);
      final monthlyMar = phaseDIntervals.firstWhere((i) => i.endDate == null);
      expect(monthlyMar.goalIntervalType, GoalIntervalType.perMonth);
      expect(monthlyMar.completionGoal, 50);
      expect(monthlyMar.goalUnitId, kg.id);
      expect(monthlyMar.habitUnitId, kg.id);
      expect(monthlyMar.startDate.month, 3);
      expect(monthlyMar.startDate.day, 1);

      h.advanceTo(DateTime(2026, 3, 20, 10));
      await h.log(habit: await h.getHabit(habitId), value: 10, asUnit: kg);

      final mar20Status = await h.statusForDay(habitId, DateTime(2026, 3, 20));
      expect(
        mar20Status.currentCompletionsInInterval,
        closeTo(10, 1e-9),
        reason: 'Monthly goal: only March logs count so far',
      );

      // fromNowOn=false on a was-active-last-period monthly: old interval ends
      // Mar 31, new one starts Apr 1 with createdAt also Apr 1.
      h.advanceTo(DateTime(2026, 4, 15, 10));
      final preSpecial = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preSpecial,
          fromNowOn: false,
          completionGoal: 55,
        ),
      );

      phaseDIntervals = await h.allIntervals(habitId);
      final endedMonthly = phaseDIntervals.firstWhere(
        (i) => i.id == monthlyMar.id,
      );
      expect(endedMonthly.endDate, isNotNull);
      expect(endedMonthly.endDate!.month, 3);
      expect(
        endedMonthly.endDate!.day,
        31,
        reason: 'Special flow ends previous interval at last day of Mar',
      );

      final monthlyApr = phaseDIntervals.firstWhere((i) => i.endDate == null);
      expect(monthlyApr.completionGoal, 55);
      expect(monthlyApr.startDate.month, 4);
      expect(
        monthlyApr.startDate.day,
        1,
        reason: 'Special flow: new monthly starts Apr 1',
      );
      expect(monthlyApr.createdAt.month, 4);
      expect(
        monthlyApr.createdAt.day,
        1,
        reason: 'Special flow: createdAt=start of current month (Apr 1)',
      );

      // Custom unit for goal. Custom-unit progress is direct-sum, no conversion.
      h.advanceTo(DateTime(2026, 4, 20, 10));
      final preCustomUnit = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preCustomUnit,
          fromNowOn: true,
          completionGoal: 30,
          goalUnitChoice: const CustomHabitUnit('scoops'),
        ),
      );

      phaseDIntervals = await h.allIntervals(habitId);
      final monthlyCustom = phaseDIntervals.firstWhere(
        (i) => i.endDate == null,
      );
      expect(monthlyCustom.completionGoal, 30);
      final scoopsUnit = await h.unitById(monthlyCustom.goalUnitId);
      expect(scoopsUnit.name, 'scoops');
      expect(scoopsUnit.unitType.name, 'custom');

      await h.log(
        habit: await h.getHabit(habitId),
        value: 12,
        asUnit: scoopsUnit,
      );
      final apr20Status = await h.statusForDay(habitId, DateTime(2026, 4, 20));
      expect(
        apr20Status.currentCompletionsInInterval,
        closeTo(12, 1e-9),
        reason: 'Custom goal unit sums log values directly (no conversion)',
      );

      // Combined showHabitOnDays + habitUnit edit, both propagate.
      h.advanceTo(DateTime(2026, 4, 25, 10));
      final preCombined = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preCombined,
          fromNowOn: true,
          showHabitOnDays: '1,3,5',
          habitUnitChoice: ExistingHabitUnit(grams),
        ),
      );

      phaseDIntervals = await h.allIntervals(habitId);
      final combinedInterval = phaseDIntervals.firstWhere(
        (i) => i.endDate == null,
      );
      expect(
        combinedInterval.showHabitOnDays,
        '1,3,5',
        reason: 'Schedule change propagated',
      );
      expect(
        combinedInterval.habitUnitId,
        grams.id,
        reason: 'habitUnit change propagated',
      );
      expect(combinedInterval.goalUnitId, scoopsUnit.id);
      expect(combinedInterval.completionGoal, 30);

      // 1st-of-month edge for monthly: previous interval ends Apr 30, not May.
      h.advanceTo(DateTime(2026, 5, 1, 10));
      final preShowMode = await h.getHabit(habitId);
      await h.updateHabit(
        modDto(
          preShowMode,
          fromNowOn: true,
          showHabitIntervalType: ShowHabitIntervalType.monthly,
          showHabitOnDays: '1,15',
        ),
      );

      final phaseEIntervals = await h.allIntervals(habitId);
      final endedOnMay1 = phaseEIntervals.firstWhere(
        (i) => i.id == combinedInterval.id,
      );
      expect(endedOnMay1.endDate, isNotNull);
      expect(endedOnMay1.endDate!.month, 4);
      expect(
        endedOnMay1.endDate!.day,
        30,
        reason:
            '1st-of-month edge: monthly interval ends Apr 30 (last day '
            'of previous month), not end of May',
      );

      final mayMonthly = phaseEIntervals.firstWhere((i) => i.endDate == null);
      expect(
        mayMonthly.showHabitIntervalType,
        ShowHabitIntervalType.monthly,
        reason: 'showMode change propagated',
      );
      expect(mayMonthly.showHabitOnDays, '1,15');
      expect(mayMonthly.startDate.month, 5);
      expect(mayMonthly.startDate.day, 1);

      h.advanceTo(DateTime(2026, 5, 15, 10));
      await h.log(
        habit: await h.getHabit(habitId),
        value: 30,
        asUnit: scoopsUnit,
      );

      final may15Status = await h.statusForDay(habitId, DateTime(2026, 5, 15));
      expect(may15Status.currentCompletionsInInterval, closeTo(30, 1e-9));

      h.advanceTo(DateTime(2026, 5, 20, 10));
      final preRetire = await h.getHabit(habitId);
      await h.updateHabit(
        HabitModificationDto(
          originalHabit: preRetire,
          fromNowOn: true,
          endDate: DateTime(2026, 5, 20),
        ),
      );

      final retiredHabit = await h.getHabit(habitId);
      expect(retiredHabit.endDate, isNotNull);
      expect(retiredHabit.endDate!.day, 20);

      final habitsOnMay25 = h.habitService.getHabitsForDay(
        allHabits: [retiredHabit],
        date: DateTime(2026, 5, 25),
      );
      final may25Habits = switch (habitsOnMay25) {
        Success(:final value) => value,
        Failure() => <dynamic>[],
      };
      expect(
        may25Habits,
        isEmpty,
        reason: 'Retired habit is excluded from the active list after endDate',
      );
      expect(
        retiredHabit.completionLogs
            .where(
              (l) =>
                  !l.isDeleted && l.logTime.month == 5 && l.logTime.day == 15,
            )
            .length,
        1,
        reason: 'Retirement preserves completion history',
      );

      h.advanceTo(DateTime(2026, 5, 25, 10));
      final preUnRetire = await h.getHabit(habitId);
      await h.updateHabit(
        HabitModificationDto(
          originalHabit: preUnRetire,
          fromNowOn: true,
          clearEndDate: true,
        ),
      );

      final unRetiredHabit = await h.getHabit(habitId);
      expect(
        unRetiredHabit.endDate,
        isNull,
        reason: 'clearEndDate=true un-retires the habit',
      );

      // Regression guard: a DTO that omits endDate without clearEndDate must
      // preserve the retirement marker.
      await h.updateHabit(
        HabitModificationDto(
          originalHabit: unRetiredHabit,
          fromNowOn: true,
          endDate: DateTime(2026, 5, 27),
        ),
      );
      final reRetired = await h.getHabit(habitId);
      expect(reRetired.endDate, isNotNull);

      await h.updateHabit(modDto(reRetired, fromNowOn: true));
      final afterInnocuousUpdate = await h.getHabit(habitId);
      expect(
        afterInnocuousUpdate.endDate,
        isNotNull,
        reason: 'Omitting endDate (no clearEndDate) must preserve retirement',
      );

      await h.updateHabit(
        HabitModificationDto(
          originalHabit: afterInnocuousUpdate,
          fromNowOn: true,
          clearEndDate: true,
        ),
      );

      // resetHabit hard-deletes all logs and intervals, opens a fresh interval
      // with prior settings, and soldier HP re-derives to baseline.
      h.advanceTo(DateTime(2026, 6, 1, 10));
      final preReset = await h.getHabit(habitId);
      final soldierBefore = preReset.soldier;
      expect(soldierBefore, isNotNull);
      final logCountBeforeReset = preReset.completionLogs
          .where((l) => !l.isDeleted)
          .length;
      expect(
        logCountBeforeReset,
        greaterThan(0),
        reason: 'Sanity: logs accumulated before reset',
      );

      await h.resetHabit(preReset);

      final afterReset = await h.getHabit(habitId);

      expect(
        afterReset.habitIntervals,
        hasLength(1),
        reason: 'Reset: all prior intervals hard-deleted, one fresh remains',
      );
      final freshInterval = afterReset.habitIntervals.single;
      expect(freshInterval.startDate.month, 6);
      expect(freshInterval.startDate.day, 1);
      expect(
        freshInterval.goalIntervalType,
        GoalIntervalType.perMonth,
        reason: 'Reset preserves goal interval type from prior active',
      );
      expect(freshInterval.completionGoal, 30);
      expect(freshInterval.habitUnitId, grams.id);
      expect(freshInterval.goalUnitId, scoopsUnit.id);

      expect(
        afterReset.completionLogs.where((l) => !l.isDeleted),
        isEmpty,
        reason: 'Reset hard-deletes all completion logs',
      );

      expect(afterReset.soldier, isNotNull);
      expect(
        afterReset.hpPercentage,
        HabitHpCalculationService.initialHpValue,
        reason: 'Empty logs after reset, HP re-derives to baseline',
      );
      expect(afterReset.name, preReset.name);
      expect(afterReset.categoryType, preReset.categoryType);

      expect(
        await h.streakNow(habitId),
        0,
        reason: 'Fresh habit has streak 0 on the day of reset (no logs yet)',
      );

      h.advanceTo(DateTime(2026, 6, 15, 10));
      await h.log(
        habit: await h.getHabit(habitId),
        value: 30,
        asUnit: scoopsUnit,
      );

      final jun15Status = await h.statusForDay(habitId, DateTime(2026, 6, 15));
      expect(jun15Status.currentCompletionsInInterval, closeTo(30, 1e-9));
      expect(
        await h.streakNow(habitId),
        greaterThanOrEqualTo(1),
        reason: 'Post-reset log rebuilds streak from 1',
      );

      // Regression guard for a DST bug where day.add(Duration(days: 1)) drifted
      // past today and the latest log was dropped. Now uses day.nextDay().
      final finalHabit = await h.getHabit(habitId);
      expect(
        finalHabit.completionLogs.where((l) => !l.isDeleted).length,
        1,
        reason: 'Fresh habit has exactly the one Jun 15 log',
      );
      expect(
        finalHabit.hpPercentage,
        greaterThan(HabitHpCalculationService.initialHpValue),
        reason: 'Completion on fresh habit heals HP above baseline',
      );
    },
  );

  // Bad habits invert good-habit semantics: each log costs silver, no XP,
  // status flips between badHabitFree and badHabitReset, HP curve inverts.
  test('bad habit across 2 weeks: free → reset → free', () async {
    h.advanceTo(DateTime(2026, 1, 1, 10));

    final times = await h.unitById(DefaultDbData.unitTimesId);

    final bad = await h.createCustomHabit(
      name: 'Quit smoking',
      habitUnit: times,
      goalUnit: times,
      completionGoal: 0,
      isBadHabit: true,
    );
    final badId = bad.id;

    expect(bad.isBadHabit, isTrue);

    for (var day = 1; day <= 7; day++) {
      h.advanceTo(DateTime(2026, 1, day, 23, 59));
    }
    // Assert from Jan 8 so Jan 1 to 7 are all past days.
    h.advanceTo(DateTime(2026, 1, 8, 8));
    for (var day = 1; day <= 7; day++) {
      final s = await h.statusForDay(badId, DateTime(2026, 1, day));
      expect(
        s.status.name,
        'badHabitFree',
        reason: 'Bad habit with no logs on day $day → badHabitFree',
      );
    }

    verifyNever(() => h.mockUserRepository.grantExp(any()));
    verifyNever(() => h.mockUserRepository.grantSilver(any()));

    // Day 8: one log slips through. silver -1, no XP.
    h.advanceTo(DateTime(2026, 1, 8, 14));
    await h.log(habit: await h.getHabit(badId), value: 1, asUnit: times);

    final day8Status = await h.statusForDay(badId, DateTime(2026, 1, 8));
    expect(
      day8Status.status.name,
      'badHabitReset',
      reason: 'A log on the day turns status to badHabitReset',
    );

    final silverArgs = verify(
      () => h.mockUserRepository.grantSilver(captureAny()),
    ).captured.cast<int>();
    expect(silverArgs, [
      -1,
    ], reason: 'Bad habit log deducts exactly 1 silver, no more');
    verifyNever(() => h.mockUserRepository.grantExp(any()));

    // The log row carries computed gainedExperience even though no XP was
    // granted to the user. We only assert on grantExp here, not on the row.

    for (var day = 9; day <= 14; day++) {
      h.advanceTo(DateTime(2026, 1, day, 23, 59));
    }
    h.advanceTo(DateTime(2026, 1, 15, 8));
    for (var day = 9; day <= 14; day++) {
      final s = await h.statusForDay(badId, DateTime(2026, 1, day));
      expect(
        s.status.name,
        'badHabitFree',
        reason: 'Bad habit with no logs on day $day → badHabitFree',
      );
    }

    // Day 8 verify above consumed the single grantSilver(-1). verifyNever
    // here checks no further calls happened since.
    verifyNever(() => h.mockUserRepository.grantSilver(any()));
    verifyNever(() => h.mockUserRepository.grantExp(any()));
  });
}
