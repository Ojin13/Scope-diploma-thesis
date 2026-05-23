import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/text/app_text_styles.dart';

class StatsRadarChart extends StatelessWidget {
  const StatsRadarChart({
    required this.strength,
    required this.intelligence,
    required this.social,
    required this.vitality,
    required this.clarity,
    required this.charisma,
    required this.willpower,
    super.key,
  });
  final double strength;
  final double intelligence;
  final double social;
  final double vitality;
  final double clarity;
  final double charisma;
  final double willpower;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    const maxValue = 100.0;
    const minValue = 0.0;

    const statOrder = [
      RealLifeStatType.intelligence,
      RealLifeStatType.strength,
      RealLifeStatType.social,
      RealLifeStatType.vitality,
      RealLifeStatType.clarity,
      RealLifeStatType.charisma,
      RealLifeStatType.willpower,
    ];

    return AspectRatio(
      aspectRatio: 1.1,
      child: RadarChart(
        RadarChartData(
          radarShape: RadarShape.polygon,
          dataSets: [
            RadarDataSet(
              fillColor: colors.primary.withValues(alpha: 0.3),
              borderColor: colors.primary,
              borderWidth: 2,
              entryRadius: 3,
              dataEntries: [
                RadarEntry(value: intelligence),
                RadarEntry(value: strength),
                RadarEntry(value: social),
                RadarEntry(value: vitality),
                RadarEntry(value: clarity),
                RadarEntry(value: charisma),
                RadarEntry(value: willpower),
              ],
            ),
            // invisible dataset to pin the scale at 100
            RadarDataSet(
              fillColor: Colors.transparent,
              borderColor: Colors.transparent,
              borderWidth: 0,
              entryRadius: 0,
              dataEntries: [
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
                const RadarEntry(value: maxValue),
              ],
            ),
            // invisible dataset to anchor 0 at the center
            RadarDataSet(
              fillColor: Colors.transparent,
              borderColor: Colors.transparent,
              borderWidth: 0,
              entryRadius: 0,
              dataEntries: [
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
                const RadarEntry(value: minValue),
              ],
            ),
          ],

          radarTouchData: RadarTouchData(enabled: true),
          radarBorderData: BorderSide(color: colors.containerDark, width: 2),
          tickBorderData: BorderSide(color: colors.containerDark),
          gridBorderData: BorderSide(color: colors.containerDark, width: 10),
          titlePositionPercentageOffset: 0.05,
          getTitle: (index, angle) {
            return RadarChartTitle(
              text: '',
              children: [
                TextSpan(
                  text:
                      '${String.fromCharCode(statOrder[index].icon.codePoint)}\n',
                  style: TextStyle(
                    fontFamily: statOrder[index].icon.fontFamily,
                    package: statOrder[index].icon.fontPackage,
                    color: colors.primaryDeep,
                    fontSize: AppSpacing.mdx,
                    height: 1.1,
                  ),
                ),
                TextSpan(
                  text: statOrder[index].shortName,
                  style: AppTextStyles.medium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text:
                      '\n${[intelligence, strength, social, vitality, clarity, charisma, willpower][index].toInt()}',
                  style: AppTextStyles.small.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
          },
          radarBackgroundColor: Theme.of(
            context,
          ).extension<AppColors>()?.getColor(AppColorType.inputColor),
          tickCount: 3,
          ticksTextStyle: TextStyle(color: colors.transparent),
        ),
      ),
    );
  }
}
