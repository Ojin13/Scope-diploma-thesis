import 'package:flutter/material.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/presentation/widgets/task_tile.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

const double _kIndentWidth = 40;
const double _kLineThickness = 3;
// aligns with the checkbox on a single line task
const double _kConnectorVerticalOffset = 20;
// must match the bottom margin applied between items
const double _kVerticalGap = 6;

class TaskTree extends StatelessWidget {
  const TaskTree({
    required this.timePeriodType,
    required this.task,
    required this.date,
    super.key,
    this.indentLevel = 0,
    this.skipFirstLevel = false,
    this.isLastSibling = true,
    this.ancestorContinuation = const [],
    this.skipCrossTimePeriodSubtasks = true,
    this.isLastInList = false,
  });
  final TimePeriodType timePeriodType;
  final Task task;
  final DateTime date;
  final int indentLevel;

  final bool skipFirstLevel;
  // last sibling draws an L connector, otherwise a T connector
  final bool isLastSibling;
  // which ancestor levels still need a continuation line, index 0 is parent
  final List<bool> ancestorContinuation;
  final bool skipCrossTimePeriodSubtasks;
  final bool isLastInList;

  @override
  Widget build(BuildContext context) {
    final subTasks = skipCrossTimePeriodSubtasks
        ? task.subTasks
              .where((s) => s.timePeriod.timePeriodType == timePeriodType)
              .toList()
        : task.subTasks;

    final effectiveIndentLevel = skipFirstLevel ? indentLevel : indentLevel + 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!skipFirstLevel)
          _TaskTreeItem(
            timePeriodType: timePeriodType,
            task: task,
            date: date,
            indentLevel: indentLevel,
            isLastSibling: isLastSibling,
            ancestorContinuation: ancestorContinuation,
            removeBottomMargin: isLastInList && subTasks.isEmpty,
          ),
        ...List.generate(subTasks.length, (index) {
          final subtask = subTasks[index];
          final isLast = index == subTasks.length - 1;

          List<bool> childAncestorContinuation;
          if (skipFirstLevel) {
            childAncestorContinuation = List.from(ancestorContinuation);
          } else {
            childAncestorContinuation = [
              !isLastSibling,
              ...ancestorContinuation,
            ];
          }

          return TaskTree(
            timePeriodType: timePeriodType,
            task: subtask,
            date: date,
            indentLevel: effectiveIndentLevel,
            isLastSibling: isLast,
            ancestorContinuation: childAncestorContinuation,
            skipCrossTimePeriodSubtasks: skipCrossTimePeriodSubtasks,
            isLastInList: isLastInList && isLast,
          );
        }),
      ],
    );
  }
}

class _TaskTreeItem extends StatelessWidget {
  const _TaskTreeItem({
    required this.timePeriodType,
    required this.task,
    required this.date,
    required this.indentLevel,
    required this.isLastSibling,
    required this.ancestorContinuation,
    this.removeBottomMargin = false,
  });
  final TimePeriodType timePeriodType;
  final Task task;
  final DateTime date;
  final int indentLevel;
  final bool isLastSibling;
  final List<bool> ancestorContinuation;

  final bool removeBottomMargin;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>();
    final lineColor = colors!.getColor(AppColorType.containerDecoration);

    return AppContainer(
      margin: removeBottomMargin
          ? EdgeInsets.zero
          : const EdgeInsets.only(bottom: _kVerticalGap),
      backgroundColor: AppColorType.transparent,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (indentLevel > 0) ...[
              SizedBox(
                width: indentLevel * _kIndentWidth,
                child: CustomPaint(
                  painter: _TreeConnectorPainter(
                    indentLevel: indentLevel,
                    isLastSibling: isLastSibling,
                    ancestorContinuation: ancestorContinuation,
                    lineColor: lineColor,
                    lineThickness: _kLineThickness,
                    indentWidth: _kIndentWidth,
                  ),
                ),
              ),
            ],

            Expanded(
              child: TaskTile(
                task: task,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TreeConnectorPainter extends CustomPainter {
  _TreeConnectorPainter({
    required this.indentLevel,
    required this.isLastSibling,
    required this.ancestorContinuation,
    required this.lineColor,
    required this.lineThickness,
    required this.indentWidth,
  });
  final int indentLevel;
  final bool isLastSibling;
  final List<bool> ancestorContinuation;
  final Color lineColor;
  final double lineThickness;
  final double indentWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = lineThickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    const connectorY = _kConnectorVerticalOffset;

    final currentLevelX = (indentLevel - 1) * indentWidth + (indentWidth / 2);

    final horizontalEndX = size.width - 2;
    canvas.drawLine(
      Offset(currentLevelX, connectorY),
      Offset(horizontalEndX, connectorY),
      paint,
    );

    if (isLastSibling) {
      canvas.drawLine(
        Offset(currentLevelX, -_kVerticalGap + 2),
        Offset(currentLevelX, connectorY),
        paint,
      );
    } else {
      canvas.drawLine(
        Offset(currentLevelX, -_kVerticalGap + 2),
        Offset(currentLevelX, size.height + _kVerticalGap),
        paint,
      );
    }

    for (
      var i = 0;
      i < ancestorContinuation.length && i < indentLevel - 1;
      i++
    ) {
      if (ancestorContinuation[i]) {
        final ancestorX =
            (indentLevel - 2 - i) * indentWidth + (indentWidth / 2);
        canvas.drawLine(
          Offset(ancestorX, -_kVerticalGap + 2),
          Offset(ancestorX, size.height + _kVerticalGap),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TreeConnectorPainter oldDelegate) {
    return indentLevel != oldDelegate.indentLevel ||
        isLastSibling != oldDelegate.isLastSibling ||
        ancestorContinuation != oldDelegate.ancestorContinuation ||
        lineColor != oldDelegate.lineColor;
  }
}
