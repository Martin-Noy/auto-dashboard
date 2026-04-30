import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/models/interval_data.dart';
import '../../domain/services/interval_service.dart';

part 'interval_data_provider.g.dart';

@Riverpod(keepAlive: true)
Future<IntervalData> intervalData(IntervalDataRef ref) async {
  final jsonString = await rootBundle
      .loadString(AppConstants.maintenanceIntervalsAsset);
  return IntervalService().parse(jsonString);
}
