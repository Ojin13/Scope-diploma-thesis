import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/checklist/presentation/widgets/checklist_progress_banner.dart';
import 'package:scope/features/projects/presentation/widgets/project_dropdown_select.dart';
import 'package:scope/features/tasks/presentation/global_bloc/tasks_bloc.dart';
import 'package:scope/features/tasks/presentation/pages/lifegrid/tutorial/lifegrid_tutorial_cubit.dart';
import 'package:scope/features/tasks/presentation/pages/lifegrid/tutorial/lifegrid_tutorial_overlay.dart';
import 'package:scope/features/tasks/presentation/services/lifegrid_tutorial_preferences_service.dart';
import 'package:scope/features/tasks/presentation/widgets/time_period_viewer/time_period_viewer.dart';
import 'package:scope/features/wishlist/presentation/widgets/silver_amount.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class LifegridPage extends StatefulWidget {
  const LifegridPage({super.key});

  @override
  State<LifegridPage> createState() => _LifegridPageState();
}

class _LifegridPageState extends State<LifegridPage> {
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;
  bool _isJumpingFromTab = false;

  static const List<TimePeriodType> _timePeriods = [
    TimePeriodType.day,
    TimePeriodType.week,
    TimePeriodType.month,
    TimePeriodType.year,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LifegridTutorialCubit(
        preferencesService: getIt<LifegridTutorialPreferencesService>(),
      ),
      child: _buildScaffold(context),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    return PageRoot(
      includePadding: false,
      customAppBarTitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.title(
            'Lifegrid',
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
          ),
          ProjectDropdownSelect(
            onSettingsTap: () =>
                const ProjectManagementRoute().push<void>(context),
          ),
        ],
      ),
      actions: [
        const Padding(
          padding: EdgeInsetsGeometry.only(right: AppSpacing.md),
          child: SilverAmount(),
        ),
        IconButton(
          icon: const Icon(Icons.search_rounded),
          onPressed: () {
            const TaskSearchRoute(isSelectionMode: false).push<void>(context);
          },
        ),
      ],
      body: Stack(
        children: [
          _buildBodyColumn(context),
          const LifegridTutorialOverlay(),
        ],
      ),
    );
  }

  Widget _buildBodyColumn(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        const ChecklistProgressBanner(),
        Padding(
          padding: const EdgeInsets.only(
            right: AppSpacing.md,
            left: AppSpacing.md,
          ),
          child: _buildPeriodControls(context),
        ),
        Expanded(
          child: PageView(
            physics: const PageScrollPhysics(parent: ClampingScrollPhysics()),
            onPageChanged: (pageIndex) {
              // skip intermediate changes from a tab tap, otherwise the
              // tab indicator stutters as each page in between fires
              if (_isJumpingFromTab) return;
              _switchToIndex(pageIndex);
            },
            controller: _pageController,
            children: [
              for (final type in _timePeriods)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: TimePeriodViewer(timePeriodType: type),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodControls(BuildContext context) {
    return AppTabBar(
      hasContent: false,
      currentIndex: _currentPageIndex,
      onTabChanged: (index) {
        _switchToIndex(index);
        _jumpToPage(index);
      },
      tabs: [
        AppTabBarData(title: 'Day'),
        AppTabBarData(title: 'Week'),
        AppTabBarData(title: 'Month'),
        AppTabBarData(title: 'Year'),
      ],
    );
  }

  void _switchToIndex(int newIndex) {
    if (newIndex == _currentPageIndex) return;
    final previousPeriodType = _timePeriods[_currentPageIndex];
    final newPeriodType = _timePeriods[newIndex];
    setState(() {
      _currentPageIndex = newIndex;
    });
    context.read<TasksBloc>().add(
      TasksBlocEvent.switchTimePeriodWithSync(
        newPeriodType,
        previousPeriodType,
      ),
    );
  }

  Future<void> _jumpToPage(int pageIndex) async {
    _isJumpingFromTab = true;
    try {
      await _pageController.animateToPage(
        pageIndex,
        duration: AppTabBar.tabSwitchDuration,
        curve: Curves.easeInOut,
      );
    } finally {
      _isJumpingFromTab = false;
    }
  }
}
