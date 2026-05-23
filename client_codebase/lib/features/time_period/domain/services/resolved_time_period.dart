import 'package:scope_core/layers/domain/models/time_period/time_period.dart';

// childAnchor keeps the raw date so mid-period children stay on their real day
class ResolvedTimePeriod {
  const ResolvedTimePeriod({
    required this.timePeriod,
    required this.childAnchor,
  });

  final TimePeriod timePeriod;
  final DateTime childAnchor;
}
