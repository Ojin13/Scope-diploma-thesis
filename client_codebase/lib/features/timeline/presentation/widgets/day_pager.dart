import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/timeline/presentation/global_bloc/timeline_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class DayPager extends StatefulWidget {
  const DayPager({required this.initialDate, super.key});
  final DateTime initialDate;

  @override
  State<DayPager> createState() => _DayPagerState();
}

class _DayPagerState extends State<DayPager> {
  late final List<DateTime> days;
  late final List<List<DateTime>> pages;
  late final PageController controller;
  final pageSize = 7;

  @override
  void initState() {
    super.initState();
    final startDay = widget.initialDate.subtract(const Duration(days: 365 * 5));
    final endDay = widget.initialDate.add(const Duration(days: 365 * 5));
    days = _generateDays(startDay.getStartOfWeek(), endDay.getEndOfWeek());
    pages = _chunkDaysToPages(days, pageSize);

    final initialDayIndex = days.indexWhere(
      (d) =>
          d.year == widget.initialDate.year &&
          d.month == widget.initialDate.month &&
          d.day == widget.initialDate.day,
    );

    final initialPage = initialDayIndex ~/ pageSize;

    controller = PageController(initialPage: initialPage);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimelineBloc, TimelineBlocState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.sm),
            _buildTopSection(state),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 60,
              child: PageView.builder(
                controller: controller,
                clipBehavior: Clip.none,
                itemCount: pages.length,
                itemBuilder: (context, pageIndex) {
                  final selectedWeek = pages[pageIndex];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: selectedWeek.map((date) {
                        return _buildDayChip(
                          date,
                          state.timelineData.selectedDate,
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.smx),
          ],
        );
      },
    );
  }

  Widget _buildTopSection(TimelineBlocState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: AppText.body(
                    state.timelineData.selectedDate.toReadableDate(),
                    boldText: true,
                    bigBody: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                const AppIcon(
                  icon: Icons.calendar_today_rounded,
                  size: 16,
                  color: AppColorType.textDark,
                ),
              ],
            ),
          ),

          Row(
            children: [
              AppIconButton(
                size: 25,
                iconColor: AppColorType.textPrimary,
                ignorePadding: true,
                icon: Icons.chevron_left,
                onPressed: () {
                  controller.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
              const SizedBox(width: AppSpacing.sm),
              AppIconButton(
                size: 25,
                iconColor: AppColorType.textPrimary,
                ignorePadding: true,
                icon: Icons.chevron_right,
                onPressed: () {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<DateTime> _generateDays(DateTime startDay, DateTime endDay) {
    final result = <DateTime>[];
    var current = startDay.getStartOfDay();

    while (current.isBefore(endDay) || current.isAtSameMomentAs(endDay)) {
      result.add(current);
      current = current.nextDay();
    }

    return result;
  }

  List<List<T>> _chunkDaysToPages<T>(List<T> list, int pageSize) {
    final chunks = <List<T>>[];
    for (var i = 0; i < list.length; i += pageSize) {
      chunks.add(
        list.sublist(
          i,
          i + pageSize > list.length ? list.length : i + pageSize,
        ),
      );
    }
    return chunks;
  }

  Widget _buildDayChip(DateTime date, DateTime selectedDate) {
    final isSelected = date.isSameDay(selectedDate);
    final isToday = date.isSameDay(MockableDate.localNow());

    return GestureDetector(
      onTap: () {
        context.read<TimelineBloc>().add(
          TimelineBlocEvent.setCurrentDate(date),
        );
      },
      child: AppContainer(
        backgroundColor: AppColorType.inputColor,
        showBorder: isSelected || isToday || true,
        borderColor: isSelected
            ? AppColorType.primary
            : isToday
            ? AppColorType.secondaryDeep
            : AppColorType.containerDecoration,
        borderWidth: 2,
        height: 55,
        width: 48,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText.medium(
              date.day.toString(),
              noPadding: true,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: 5),
            AppText.medium(
              date.getDayShortcut(),
              boldText: true,
              noPadding: true,
            ),
          ],
        ),
      ),
    );
  }
}
