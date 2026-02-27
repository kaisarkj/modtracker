// Экран статистики (обертка для новой версии)
import 'package:flutter/material.dart';
import 'statistics_screen_new.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const StatisticsScreenNew();
  }
}
