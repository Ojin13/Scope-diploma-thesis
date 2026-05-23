part of '../../typed_routes.dart';

// ----------- Task List Page -----------
class TaskListRoute extends AuthRequiredRouteData with $TaskListRoute {
  const TaskListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LifegridPage();
}

// ----------- Task Search Page -----------
class TaskSearchRoute extends AuthRequiredRouteData with $TaskSearchRoute {
  const TaskSearchRoute({required this.isSelectionMode});

  final bool isSelectionMode;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      TaskSearchPage(isSelectionMode: isSelectionMode);
}

// ----------- Create Journal Entry Page -----------
class CreateJournalEntryRoute extends AuthRequiredRouteData
    with $CreateJournalEntryRoute {
  const CreateJournalEntryRoute({
    required this.periodType,
    required this.periodStart,
    this.purpose,
    this.goalId,
  });

  CreateJournalEntryRoute.fromTimePeriod({
    required TimePeriod timePeriod,
    JournalEntryPurpose? purpose,
    this.goalId,
  }) : periodType = timePeriod.timePeriodType.name,
       periodStart = timePeriod.timeValue.toDateString(),
       purpose = purpose?.name;

  final String periodType;
  final String periodStart;
  final String? purpose;
  final String? goalId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final timePeriod = TimePeriod.fromRouteParams(
      periodType: periodType,
      periodStart: periodStart,
    );

    final parsedPurpose = purpose != null
        ? JournalEntryPurpose.values.byName(purpose!)
        : null;

    return CreateJournalEntryPage(
      timePeriod: timePeriod,
      purpose: parsedPurpose,
      goalId: goalId,
    );
  }
}

// ----------- Journal Entry Detail Page -----------
class JournalEntryDetailRoute extends AuthRequiredRouteData
    with $JournalEntryDetailRoute {
  const JournalEntryDetailRoute({required this.entryId});

  final String entryId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      JournalEntryDetailPage(entryId: entryId);
}

// ----------- Project Management Page -----------
class ProjectManagementRoute extends AuthRequiredRouteData
    with $ProjectManagementRoute {
  const ProjectManagementRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ProjectManagementPage();
}

// ----------- Modify Project Page -----------
class ModifyProjectRoute extends AuthRequiredRouteData
    with $ModifyProjectRoute {
  const ModifyProjectRoute({this.projectId});

  final String? projectId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ModifyProjectPage(projectId: projectId);
}
