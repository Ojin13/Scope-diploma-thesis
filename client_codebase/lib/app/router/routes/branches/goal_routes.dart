part of '../../typed_routes.dart';

// ----------- Goal List Page -----------
class GoalListRoute extends AuthRequiredRouteData with $GoalListRoute {
  const GoalListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const GoalListPage();
}

// ----------- Goal Detail Page -----------
class GoalDetailRoute extends AuthRequiredRouteData with $GoalDetailRoute {
  const GoalDetailRoute({required this.goalId});

  final String goalId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      GoalDetailPage(goalId: goalId);
}

// ----------- Premade Goal List Page -----------
class PremadeGoalListRoute extends AuthRequiredRouteData
    with $PremadeGoalListRoute {
  const PremadeGoalListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PremadeGoalListPage();
}

// ----------- Infocard Detail Page -----------
class InfocardDetailRoute extends AuthRequiredRouteData
    with $InfocardDetailRoute {
  const InfocardDetailRoute({required this.infocardId});

  final String infocardId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      InfocardDetailPage(infocardId: infocardId);
}

// ----------- Dungeon Detail Page -----------
class DungeonDetailRoute extends AuthRequiredRouteData
    with $DungeonDetailRoute {
  const DungeonDetailRoute({
    required this.dungeonId,
    required this.goalId,
  });

  final String dungeonId;
  final String goalId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DungeonDetailPage(dungeonId: dungeonId, goalId: goalId);
}

// ----------- Custom Goal Settings Page -----------
class CustomGoalSettingsRoute extends AuthRequiredRouteData
    with $CustomGoalSettingsRoute {
  const CustomGoalSettingsRoute({required this.goalId});

  final String goalId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      CustomGoalSettingsPage(goalId: goalId);
}

// ----------- Premade Goal Detail Page -----------
class PremadeGoalDetailRoute extends AuthRequiredRouteData
    with $PremadeGoalDetailRoute {
  const PremadeGoalDetailRoute({required this.premadeGoalId});

  final String premadeGoalId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PremadeGoalDetailPage(premadeGoalId: premadeGoalId);
}
