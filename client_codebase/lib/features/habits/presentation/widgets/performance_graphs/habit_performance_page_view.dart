import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/bloc/habit_performance_bloc.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance_bar_chart.dart';
import 'package:scope/features/habits/presentation/widgets/performance_graphs/habit_performance_y_axis.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class HabitPerformancePageView extends StatefulWidget {
  const HabitPerformancePageView({
    required this.periodType,
    required this.pageIndex,
    required this.maxY,
    required this.habitUnitName,
    super.key,
  });

  final TimePeriodType periodType;
  final int pageIndex;
  final double maxY;
  final String habitUnitName;

  @override
  State<HabitPerformancePageView> createState() =>
      _HabitPerformancePageViewState();
}

class _HabitPerformancePageViewState extends State<HabitPerformancePageView> {
  late PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.pageIndex);
  }

  @override
  void didUpdateWidget(covariant HabitPerformancePageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // External state moved the page (e.g. jump-to-today). Animate if the
    // controller hasn't already settled on the new index from onPageChanged.
    final controllerPage = _controller.hasClients ? _controller.page : null;
    final current = controllerPage?.round() ?? oldWidget.pageIndex;
    if (widget.pageIndex != current) {
      _controller.animateToPage(
        widget.pageIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.8,
      child: Row(
        children: [
          HabitPerformanceYAxis(maxY: widget.maxY),
          Expanded(
            child: PageView.builder(
              reverse: true,
              controller: _controller,
              onPageChanged: (index) {
                context.read<HabitPerformanceBloc>().add(
                  HabitPerformanceBlocEvent.pageChanged(
                    periodType: widget.periodType,
                    pageIndex: index,
                  ),
                );
              },
              itemBuilder: (context, index) {
                return BlocBuilder<
                  HabitPerformanceBloc,
                  HabitPerformanceBlocState
                >(
                  buildWhen: (prev, cur) =>
                      prev.pageData(widget.periodType, index) !=
                          cur.pageData(widget.periodType, index) ||
                      prev.unitName != cur.unitName,
                  builder: (context, state) {
                    final points = state.pageData(widget.periodType, index);
                    if (points == null) {
                      return const Center(child: AppLoader());
                    }
                    return HabitPerformanceBarChart(
                      dataPoints: points,
                      periodType: widget.periodType,
                      habitUnitName: widget.habitUnitName,
                      maxY: widget.maxY,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
