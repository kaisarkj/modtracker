import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/auth_provider.dart';
import '../../providers/mood_provider.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/emotion_selector.dart';
import '../../../config/colors.dart';
import '../mood/mood_detail_screen.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

/// Полностью переделанный главный экран с современным дизайном
class HomeScreenNew extends StatefulWidget {
  final Function(int)? onNavigate;
  
  const HomeScreenNew({Key? key, this.onNavigate}) : super(key: key);

  @override
  State<HomeScreenNew> createState() => _HomeScreenNewState();
}

class _HomeScreenNewState extends State<HomeScreenNew> {
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final moodProvider = context.read<MoodProvider>();
    await moodProvider.init();
    await moodProvider.loadMoodEntries(limit: 50);
  }

  String _getGreeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.goodMorning;
    if (hour < 18) return l10n.goodAfternoon;
    return l10n.goodEvening;
  }

  String _getMotivationalQuote(AppLocalizations l10n) {
    final quotes = [
      l10n.quote1,
      l10n.quote2,
      l10n.quote3,
      l10n.quote4,
      l10n.quote5,
    ];
    return quotes[DateTime.now().day % quotes.length];
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final moodProvider = context.watch<MoodProvider>();
    final l10n = AppLocalizations.of(context)!;
    final user = authProvider.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: CustomScrollView(
          slivers: [
            // Hero Section с приветствием
            SliverToBoxAdapter(
              child: _buildHeroSection(user?.name ?? l10n.user, l10n),
            ),
            
            // Quick Actions
            SliverToBoxAdapter(
              child: _buildQuickActions(context, l10n),
            ),
            
            // Mood Calendar Widget
            SliverToBoxAdapter(
              child: _buildMoodCalendar(moodProvider, l10n),
            ),
            
            // Weekly Chart
            SliverToBoxAdapter(
              child: _buildWeeklyChart(moodProvider, l10n),
            ),
            
            // Recent Entries
            SliverToBoxAdapter(
              child: _buildRecentEntries(moodProvider, l10n),
            ),
            
            // Ежедневное вдохновение
            SliverToBoxAdapter(
              child: _buildDailyInspiration(l10n),
            ),
            
            // Отступ снизу
            SliverToBoxAdapter(
              child: SizedBox(height: Responsive.h(100)),
            ),
          ],
        ),
      ),
    );
  }

  /// Hero секция с приветствием
  Widget _buildHeroSection(String userName, AppLocalizations l10n) {
    final languageCode = Localizations.localeOf(context).languageCode;
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: GlassmorphismHeroCard(
        backgroundGradient: AppColors.heroGradient,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Аватар с градиентной обводкой
                Container(
                  padding: EdgeInsets.all(Responsive.w(3)),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: AppColors.secondaryGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Container(
                    width: Responsive.w(56),
                    height: Responsive.w(56),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                        style: GoogleFonts.poppins(
                          fontSize: Responsive.sp(24),
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryGradient.first,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: Responsive.w(16)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_getGreeting(l10n)}, $userName! 👋',
                        style: GoogleFonts.poppins(
                          fontSize: Responsive.sp(18),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: Responsive.h(4)),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: Colors.white70,
                          ),
                        SizedBox(width: Responsive.w(6)),
                          Text(
                            DateFormat('d MMMM, EEEE', languageCode).format(DateTime.now()),
                            style: GoogleFonts.poppins(
                              fontSize: Responsive.sp(13),
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.h(16)),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: Responsive.w(12),
                vertical: Responsive.h(8),
              ),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _getMotivationalQuote(l10n),
                style: GoogleFonts.poppins(
                  fontSize: Responsive.sp(13),
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Быстрые действия
  Widget _buildQuickActions(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            duration: const Duration(milliseconds: 600),
            child: Text(
              l10n.quickActions,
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
            childAspectRatio: 1.1,
            children: [
              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: QuickActionCard(
                  title: l10n.addMood,
                  icon: Icons.add_circle_outline,
                  gradient: AppColors.primaryGradient,
                  onTap: () {
                    if (widget.onNavigate != null) {
                      widget.onNavigate?.call(2);
                    } else {
                      context.push('/add-mood');
                    }
                  },
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: QuickActionCard(
                  title: l10n.statistics,
                  icon: Icons.show_chart,
                  gradient: AppColors.successGradient,
                  onTap: () {
                    if (widget.onNavigate != null) {
                      widget.onNavigate?.call(1);
                    } else {
                      context.push('/statistics');
                    }
                  },
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: QuickActionCard(
                  title: l10n.exercises,
                  icon: Icons.self_improvement,
                  gradient: AppColors.warningGradient,
                  onTap: () {
                    if (widget.onNavigate != null) {
                      widget.onNavigate?.call(3);
                    } else {
                      context.push('/exercises');
                    }
                  },
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: QuickActionCard(
                  title: l10n.journal,
                  icon: Icons.book_outlined,
                  gradient: AppColors.secondaryGradient,
                  onTap: () {
                    context.push('/journal');
                  },
                ),
              ),
              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: QuickActionCard(
                  title: l10n.motivation,
                  icon: Icons.auto_awesome,
                  gradient: AppColors.happyGradient,
                  onTap: () => _showMotivationQuotes(context, l10n),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showMotivationQuotes(BuildContext context, AppLocalizations l10n) {
    final quotes = [
      l10n.quote1,
      l10n.quote2,
      l10n.quote3,
      l10n.quote4,
      l10n.quote5,
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.motivation,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: quotes.length,
                itemBuilder: (context, index) {
                  return FadeInUp(
                    delay: Duration(milliseconds: index * 100),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: index % 2 == 0 
                            ? AppColors.primaryGradient 
                            : AppColors.secondaryGradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: (index % 2 == 0 
                              ? AppColors.primaryGradient.first 
                              : AppColors.secondaryGradient.first).withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.format_quote, color: Colors.white, size: 30),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              quotes[index],
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Календарь настроений
  Widget _buildMoodCalendar(MoodProvider moodProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 500),
      child: CustomCard(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.moodCalendar,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.calendar_month,
                  color: AppColors.primaryGradient.first,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildMiniCalendar(moodProvider),
          ],
        ),
      ),
    );
  }

  /// Мини-календарь с эмоциями
  Widget _buildMiniCalendar(MoodProvider moodProvider) {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: daysInMonth,
      itemBuilder: (context, index) {
        final day = index + 1;
        final date = DateTime(now.year, now.month, day);
        
        // Найти запись настроения для этого дня
        final dayEntries = moodProvider.moodEntries.where(
          (e) => e.entryDate.day == day && e.entryDate.month == now.month,
        );
        final entry = dayEntries.isNotEmpty ? dayEntries.first : null;
        
        Color? dayColor;
        if (entry != null) {
          dayColor = AppColors.getEmotionColor(entry.emotion);
        }
        
        return Container(
          decoration: BoxDecoration(
            color: dayColor?.withOpacity(0.3) ?? Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
            border: day == now.day
                ? Border.all(color: AppColors.primaryGradient.first, width: 2)
                : null,
          ),
          child: Center(
            child: Text(
              '$day',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: day == now.day ? FontWeight.bold : FontWeight.normal,
                color: dayColor != null ? Colors.white : Colors.black87,
              ),
            ),
          ),
        );
      },
    );
  }

  /// График за неделю
  Widget _buildWeeklyChart(MoodProvider moodProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: CustomCard(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.weeklyMood,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(
                  Icons.trending_up,
                  color: AppColors.successGradient.first,
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 150,
              child: _buildSimpleChart(moodProvider, l10n),
            ),
          ],
        ),
      ),
    );
  }

  /// Линейный график настроения
  Widget _buildSimpleChart(MoodProvider moodProvider, AppLocalizations l10n) {
    if (moodProvider.moodEntries.isEmpty) {
      return Center(
        child: Text(
          l10n.noData,
          style: GoogleFonts.poppins(color: Colors.grey),
        ),
      );
    }

    // Берем последние 7 записей
    final recentEntries = moodProvider.moodEntries.take(7).toList().reversed.toList();
    
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 2,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.withOpacity(0.1),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= recentEntries.length) return const SizedBox();
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    DateFormat('E', Localizations.localeOf(context).languageCode)
                        .format(recentEntries[index].entryDate),
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 10,
                    ),
                  ),
                );
              },
              reservedSize: 30,
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: (recentEntries.length - 1).toDouble(),
        minY: 0,
        maxY: 10,
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(recentEntries.length, (index) {
              return FlSpot(index.toDouble(), recentEntries[index].intensity.toDouble());
            }),
            isCurved: true,
            gradient: LinearGradient(colors: AppColors.primaryGradient),
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                radius: 4,
                color: Colors.white,
                strokeWidth: 2,
                strokeColor: AppColors.primaryGradient.first,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: AppColors.primaryGradient.map((c) => c.withOpacity(0.2)).toList(),
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Последние записи
  Widget _buildRecentEntries(MoodProvider moodProvider, AppLocalizations l10n) {
    final recentEntries = moodProvider.moodEntries.take(5).toList();
    
    if (recentEntries.isEmpty) {
      return FadeInUp(
        delay: const Duration(milliseconds: 700),
        child: CustomCard(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Icon(
                Icons.mood,
                size: 64,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.noEntriesYet,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.addFirstMood,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      );
    }
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 700),
            child: Text(
              l10n.recentEntries,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(16)),
          SizedBox(
            height: Responsive.h(220),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: recentEntries.length,
              itemBuilder: (context, index) {
                final entry = recentEntries[index];
                final gradient = AppColors.getEmotionGradient(entry.emotion);
                final emoji = AppColors.getEmotionEmoji(entry.emotion);
                
                return FadeInRight(
                  delay: Duration(milliseconds: 800 + (index * 100)),
                  child: Container(
                    width: Responsive.w(160),
                    margin: EdgeInsets.only(right: Responsive.w(12)),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: gradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: gradient.first.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () {
                          // Открыть детали записи
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MoodDetailScreen(entry: entry),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                emoji,
                                style: TextStyle(fontSize: Responsive.sp(40)),
                              ),
                              SizedBox(height: Responsive.h(8)),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${l10n.intensity}: ${entry.intensity}/10',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              if (entry.note != null && entry.note!.isNotEmpty)
                                Text(
                                  entry.note!,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.white,
                                  ),
                                ),
                              const SizedBox(height: 8),
                              Text(
                                DateFormat('HH:mm').format(entry.entryTime),
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Секция ежедневного вдохновения
  Widget _buildDailyInspiration(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 900),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.insights, // reuse "Insights" or add a new l10n key if needed, but "Insights" is fine for now
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            GlassmorphismGradientCard(
              gradient: AppColors.happyGradient,
              child: Column(
                children: [
                  const Icon(
                    Icons.format_quote,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _getMotivationalQuote(l10n),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 2,
                    width: 40,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
