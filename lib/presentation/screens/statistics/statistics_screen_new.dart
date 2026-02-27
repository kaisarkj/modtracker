import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/mood_provider.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/constants.dart';
import '../../../config/responsive.dart';

/// Экран статистики с красивыми графиками
class StatisticsScreenNew extends StatefulWidget {
  const StatisticsScreenNew({Key? key}) : super(key: key);

  @override
  State<StatisticsScreenNew> createState() => _StatisticsScreenNewState();
}

class _StatisticsScreenNewState extends State<StatisticsScreenNew> {
  String? _selectedPeriod;

  @override
  Widget build(BuildContext context) {
    final moodProvider = context.watch<MoodProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    // Initialize period if not set
    if (_selectedPeriod == null) {
      _selectedPeriod = 'week';
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: Responsive.h(120),
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                l10n.statistics,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppColors.statsGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          // Overview Cards
          SliverToBoxAdapter(
            child: _buildOverviewCards(moodProvider, l10n),
          ),

          // Period Selector
          SliverToBoxAdapter(
            child: _buildPeriodSelector(l10n, languageCode),
          ),

          // Mood Timeline Chart
          SliverToBoxAdapter(
            child: _buildMoodTimelineChart(moodProvider, l10n),
          ),

          // Emotion Distribution
          SliverToBoxAdapter(
            child: _buildEmotionDistribution(moodProvider, l10n),
          ),

          // Insights
          SliverToBoxAdapter(
            child: _buildInsights(moodProvider, l10n),
          ),

          // Activity Heatmap
          SliverToBoxAdapter(
            child: _buildActivityHeatmap(moodProvider, l10n),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: Responsive.h(100)),
          ),
        ],
      ),
    );
  }

  /// Overview Cards - статистика в карточках
  Widget _buildOverviewCards(MoodProvider moodProvider, AppLocalizations l10n) {
    final totalEntries = moodProvider.moodEntries.length;
    final avgIntensity = moodProvider.moodEntries.isEmpty
        ? 0.0
        : moodProvider.moodEntries
                .map((e) => e.intensity)
                .reduce((a, b) => a + b) /
            totalEntries;

    return Padding(
      padding: EdgeInsets.all(Responsive.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text(
              l10n.overview,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(16)),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: Responsive.w(12),
            mainAxisSpacing: Responsive.w(12),
            childAspectRatio: 1.3,
            children: [
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: StatCard(
                  title: l10n.totalEntries,
                  value: '$totalEntries',
                  icon: Icons.event_note,
                  gradient: AppColors.primaryGradient,
                  subtitle: '+12%',
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: StatCard(
                  title: l10n.avgIntensity,
                  value: avgIntensity.toStringAsFixed(1),
                  icon: Icons.trending_up,
                  gradient: AppColors.successGradient,
                  subtitle: '+0.5',
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: StatCard(
                  title: l10n.bestDay,
                  value: l10n.friday,
                  icon: Icons.stars,
                  gradient: AppColors.warningGradient,
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: StatCard(
                  title: l10n.dayStreak,
                  value: '7',
                  icon: Icons.local_fire_department,
                  gradient: AppColors.secondaryGradient,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Period Selector
  Widget _buildPeriodSelector(AppLocalizations l10n, String languageCode) {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Responsive.w(16), vertical: Responsive.h(8)),
        child: Row(
          children: ['week', 'month', 'year'].map((period) {
            final isSelected = _selectedPeriod == period;
            final periodLabel = AppConstants.getPeriodName(period, languageCode);
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedPeriod = period),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: Responsive.w(4)),
                  padding: EdgeInsets.symmetric(vertical: Responsive.h(12)),
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? LinearGradient(colors: AppColors.primaryGradient)
                        : null,
                    color: isSelected ? null : Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryGradient.first.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    periodLabel,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: Responsive.sp(14),
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : null,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Mood Timeline Chart
  Widget _buildMoodTimelineChart(MoodProvider moodProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: CustomCard(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.moodTimeline,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.show_chart,
                  color: AppColors.successGradient.first,
                ),
              ],
            ),
            SizedBox(height: Responsive.h(24)),
            SizedBox(
              height: Responsive.h(200),
              child: _buildLineChart(moodProvider, l10n),
            ),
          ],
        ),
      ),
    );
  }

  /// Line Chart с fl_chart
  Widget _buildLineChart(MoodProvider moodProvider, AppLocalizations l10n) {
    if (moodProvider.moodEntries.isEmpty) {
      return Center(
        child: Text(
          l10n.noData,
          style: GoogleFonts.poppins(color: Colors.grey),
        ),
      );
    }

    // Берем последние 7 записей
    final entries = moodProvider.moodEntries.take(7).toList().reversed.toList();
    
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 2,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: Colors.grey.withOpacity(0.2),
              strokeWidth: 1,
            );
          },
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 2,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: GoogleFonts.poppins(fontSize: Responsive.sp(10)),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= 0 && value.toInt() < entries.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      AppColors.getEmotionEmoji(entries[value.toInt()].emotion),
                      style: TextStyle(fontSize: Responsive.sp(16)),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: (entries.length - 1).toDouble(),
        minY: 0,
        maxY: 10,
        lineBarsData: [
          LineChartBarData(
            spots: entries.asMap().entries.map((entry) {
              return FlSpot(
                entry.key.toDouble(),
                entry.value.intensity.toDouble(),
              );
            }).toList(),
            isCurved: true,
            gradient: LinearGradient(colors: AppColors.successGradient),
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) {
                return FlDotCirclePainter(
                  radius: 6,
                  color: Colors.white,
                  strokeWidth: 3,
                  strokeColor: AppColors.successGradient.first,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: AppColors.successGradient
                    .map((c) => c.withOpacity(0.2))
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Emotion Distribution - круговая диаграмма
  Widget _buildEmotionDistribution(MoodProvider moodProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 700),
      child: CustomCard(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.emotionDistribution,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(18),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.h(24)),
            SizedBox(
              height: Responsive.h(200),
              child: _buildPieChart(moodProvider, l10n),
            ),
            SizedBox(height: Responsive.h(16)),
            _buildEmotionLegend(moodProvider),
          ],
        ),
      ),
    );
  }

  /// Pie Chart
  Widget _buildPieChart(MoodProvider moodProvider, AppLocalizations l10n) {
    if (moodProvider.moodEntries.isEmpty) {
      return Center(
        child: Text(
          l10n.noData,
          style: GoogleFonts.poppins(color: Colors.grey),
        ),
      );
    }

    // Подсчитываем эмоции
    final emotionCounts = <String, int>{};
    for (var entry in moodProvider.moodEntries) {
      emotionCounts[entry.emotion] = (emotionCounts[entry.emotion] ?? 0) + 1;
    }

    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 50,
        sections: emotionCounts.entries.map((entry) {
          final color = AppColors.getEmotionColor(entry.key);
          final percentage = (entry.value / moodProvider.moodEntries.length * 100);
          
          return PieChartSectionData(
            color: color,
            value: entry.value.toDouble(),
            title: '${percentage.toStringAsFixed(0)}%',
            radius: 60,
            titleStyle: GoogleFonts.poppins(
              fontSize: Responsive.sp(14),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          );
        }).toList(),
      ),
    );
  }

  /// Легенда для эмоций
  Widget _buildEmotionLegend(MoodProvider moodProvider) {
    final emotionCounts = <String, int>{};
    for (var entry in moodProvider.moodEntries) {
      emotionCounts[entry.emotion] = (emotionCounts[entry.emotion] ?? 0) + 1;
    }
    
    final languageCode = Localizations.localeOf(context).languageCode;

    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: emotionCounts.entries.map((entry) {
        final color = AppColors.getEmotionColor(entry.key);
        final emoji = AppColors.getEmotionEmoji(entry.key);
        final emotionName = AppConstants.getEmotionName(entry.key, languageCode);
        
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$emoji $emotionName: ${entry.value}',
              style: GoogleFonts.poppins(fontSize: Responsive.sp(12)),
            ),
          ],
        );
      }).toList(),
    );
  }

  /// Insights - AI-powered подсказки
  Widget _buildInsights(MoodProvider moodProvider, AppLocalizations l10n) {
    final insights = [
      {
        'icon': '🎉',
        'text': l10n.insightHappyFriday,
        'gradient': AppColors.happyGradient,
      },
      {
        'icon': '💪',
        'text': l10n.insightSport,
        'gradient': AppColors.successGradient,
      },
      {
        'icon': '😴',
        'text': l10n.insightLateNight,
        'gradient': AppColors.calmGradient,
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 800),
            child: Text(
              l10n.insights,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(16)),
          ...insights.asMap().entries.map((entry) {
            return FadeInUp(
              delay: Duration(milliseconds: 900 + (entry.key * 100)),
              child: GlassmorphismGradientCard(
                gradient: entry.value['gradient'] as List<Color>,
                margin: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Text(
                      entry.value['icon'] as String,
                      style: TextStyle(fontSize: Responsive.sp(32)),
                    ),
                    SizedBox(width: Responsive.w(16)),
                    Expanded(
                      child: Text(
                        entry.value['text'] as String,
                        style: GoogleFonts.poppins(
                          fontSize: Responsive.sp(14),
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildActivityHeatmap(MoodProvider moodProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 1200),
      child: CustomCard(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.activityMonthly,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(18),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.h(16)),
            Text(
              l10n.heatmapDescription,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(12),
                color: Colors.grey,
              ),
            ),
            SizedBox(height: Responsive.h(16)),
            _buildHeatmapGrid(moodProvider),
          ],
        ),
      ),
    );
  }

  /// Heatmap Grid - сетка активности
  Widget _buildHeatmapGrid(MoodProvider moodProvider) {
    final now = DateTime.now();
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    final firstDayOfWeek = firstDayOfMonth.weekday; // 1 (Mon) to 7 (Sun)
    
    // Подготовка данных: мапа день -> количество записей
    final dayActivity = <int, int>{};
    for (var entry in moodProvider.moodEntries) {
      if (entry.entryDate.year == now.year && entry.entryDate.month == now.month) {
        final day = entry.entryDate.day;
        dayActivity[day] = (dayActivity[day] ?? 0) + 1;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: AspectRatio(
        aspectRatio: 7 / 5,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
          ),
          // Добавляем пустые ячейки в начале для выравнивания по дням недели
          itemCount: daysInMonth + (firstDayOfWeek - 1),
          itemBuilder: (context, index) {
            if (index < firstDayOfWeek - 1) {
              return const SizedBox();
            }
            
            final day = index - (firstDayOfWeek - 2);
            final activityCount = dayActivity[day] ?? 0;
            
            // Цвет зависит от активности
            Color color;
            if (activityCount == 0) {
              color = Theme.of(context).brightness == Brightness.dark 
                ? Colors.white.withOpacity(0.05) 
                : Colors.grey.shade100;
            } else if (activityCount == 1) {
              color = AppColors.primaryGradient.first.withOpacity(0.3);
            } else if (activityCount == 2) {
              color = AppColors.primaryGradient.first.withOpacity(0.6);
            } else {
              color = AppColors.primaryGradient.first;
            }

            return Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  '$day',
                  style: TextStyle(
                    fontSize: Responsive.sp(10),
                    color: activityCount > 1 ? Colors.white : Colors.grey,
                    fontWeight: day == now.day ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
