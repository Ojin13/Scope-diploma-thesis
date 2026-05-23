part of '../../typed_routes.dart';

// ----------- Habit List Page -----------
class HabitListRoute extends AuthRequiredRouteData with $HabitListRoute {
  const HabitListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const HabitListPage();
}

// ----------- Modify Habit Page -----------
class ModifyHabitRoute extends AuthRequiredRouteData with $ModifyHabitRoute {
  const ModifyHabitRoute({
    this.existingHabitId,
    this.premadeHabitIdToUpdate,
    this.selectedIntervalType,
  }) : assert(
         existingHabitId == null || premadeHabitIdToUpdate == null,
         'Cannot provide both existingHabitId and premadeHabitIdToUpdate',
       );

  final String? existingHabitId;
  final String? premadeHabitIdToUpdate;
  final GoalIntervalType? selectedIntervalType;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ModifyHabitPage(
      selectedIntervalType: selectedIntervalType,
      existingHabitId: existingHabitId,
      premadeHabitIdToUpdate: premadeHabitIdToUpdate,
    );
  }
}

// ----------- Search Habit Icon Page -----------
class SearchIconRoute extends AuthRequiredRouteData with $SearchIconRoute {
  const SearchIconRoute({required this.currentIcon});

  final HabitIconKey currentIcon;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      SearchIconPage(currentIcon: currentIcon);
}

// ----------- Create Custom Habit Unit Page -----------
class CreateHabitUnitRoute extends AuthRequiredRouteData
    with $CreateHabitUnitRoute {
  const CreateHabitUnitRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CreateHabitUnitPage();
}

// ----------- Edit Custom Habit Unit Page -----------
class EditHabitUnitRoute extends AuthRequiredRouteData
    with $EditHabitUnitRoute {
  const EditHabitUnitRoute({required this.unitId});

  final String unitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      EditHabitUnitPage(unitId: unitId);
}

// ----------- Habit Repetition Setup Page -----------
class HabitRepetitionSetupRoute extends AuthRequiredRouteData
    with $HabitRepetitionSetupRoute {
  const HabitRepetitionSetupRoute({
    required this.intervalType,
    required this.selectedDays,
  });

  final ShowHabitIntervalType intervalType;
  final List<int> selectedDays;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return HabitRepetitionSetupPage(
      intervalType: intervalType,
      selectedDays: selectedDays,
    );
  }
}

// ----------- Habit Detail Page -----------
class HabitDetailRoute extends AuthRequiredRouteData with $HabitDetailRoute {
  const HabitDetailRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitDetailPage(habitId: habitId);
}

// ----------- Habit Timer Page -----------
class HabitTimerRoute extends AuthRequiredRouteData with $HabitTimerRoute {
  const HabitTimerRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitTimerPage(habitId: habitId);
}

// ----------- Habit Soldier Detail Page -----------
class SoldierDetailRoute extends AuthRequiredRouteData
    with $SoldierDetailRoute {
  const SoldierDetailRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      SoldierDetailPage(habitId: habitId);
}

// ----------- Habit Log List Page -----------
class HabitLogListRoute extends AuthRequiredRouteData with $HabitLogListRoute {
  const HabitLogListRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitLogListPage(habitId: habitId);
}

// ----------- Habit Interval List Page -----------
class HabitIntervalListRoute extends AuthRequiredRouteData
    with $HabitIntervalListRoute {
  const HabitIntervalListRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitIntervalListPage(habitId: habitId);
}

// ----------- Premade Habit List Page -----------
class PremadeHabitListRoute extends AuthRequiredRouteData
    with $PremadeHabitListRoute {
  const PremadeHabitListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PremadeHabitListPage();
}

// ----------- Custom Premade Habit List Page -----------
class CustomPremadeHabitListRoute extends AuthRequiredRouteData
    with $CustomPremadeHabitListRoute {
  const CustomPremadeHabitListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CustomPremadeHabitListPage();
}

// ----------- Premade Habit Detail Page -----------
class PremadeHabitDetailRoute extends AuthRequiredRouteData
    with $PremadeHabitDetailRoute {
  const PremadeHabitDetailRoute({
    required this.premadeHabitId,
    required this.isFromCache,
    this.linkToGoalId,
  });

  final String premadeHabitId;
  final bool isFromCache;

  // When set, the habit auto-connects to this goal after creation.
  final String? linkToGoalId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return PremadeHabitDetailPage(
      premadeHabitId: premadeHabitId,
      isFromCache: isFromCache,
      linkToGoalId: linkToGoalId,
    );
  }
}

// ----------- Publish Habit Page -----------
class HabitPublishRoute extends AuthRequiredRouteData with $HabitPublishRoute {
  const HabitPublishRoute({required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      HabitPublishPage(habitId: habitId);
}
