// Главный экран приложения
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../providers/auth_provider.dart';
import '../../providers/mood_provider.dart';
import '../../../config/constants.dart';
import '../../../data/models/mood_entry_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.push('/profile'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(Responsive.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Приветствие
              _buildGreeting(user?.name, l10n),
              SizedBox(height: Responsive.h(24)),

              // Кнопка добавления записи
              _buildAddMoodButton(context, l10n),
              SizedBox(height: Responsive.h(24)),

              // Быстрая статистика
              _buildQuickStats(l10n),
              SizedBox(height: Responsive.h(24)),

              // Недавние записи
              _buildRecentEntries(l10n),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/add-mood'),
        icon: const Icon(Icons.add),
        label: Text(l10n.add),
      ),
      bottomNavigationBar: _buildBottomNav(context, l10n),
    );
  }

  Widget _buildGreeting(String? name, AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    String greeting;

    if (hour < 12) {
      greeting = l10n.goodMorning;
    } else if (hour < 18) {
      greeting = l10n.goodAfternoon;
    } else {
      greeting = l10n.goodEvening;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$greeting${name != null ? ", $name" : ""}! 👋',
              style: TextStyle(
                fontSize: Responsive.sp(24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.h(8)),
            Text(
              l10n.howAreYouFeelingToday,
              style: TextStyle(
                fontSize: Responsive.sp(16),
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMoodButton(BuildContext context, AppLocalizations l10n) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => context.push('/add-mood'),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(Responsive.w(20)),
          backgroundColor: const Color(0xFF6C63FF),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.edit_note, size: Responsive.w(28)),
            SizedBox(width: Responsive.w(12)),
            Text(
              l10n.recordMood,
              style: TextStyle(fontSize: Responsive.sp(18), fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(AppLocalizations l10n) {
    return Consumer<MoodProvider>(
      builder: (context, moodProvider, child) {
        final todayEntries = moodProvider.getTodayEntries();
        final totalEntries = moodProvider.moodEntries.length;
        final latestEntry = moodProvider.getLatestEntry();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.statistics,
              style: TextStyle(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.h(12)),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    l10n.today,
                    todayEntries.length.toString(),
                    Icons.today,
                    const Color(0xFF4ECDC4),
                  ),
                ),
                SizedBox(width: Responsive.w(12)),
                Expanded(
                  child: _buildStatCard(
                    l10n.total,
                    totalEntries.toString(),
                    Icons.bar_chart,
                    const Color(0xFFFF6584),
                  ),
                ),
              ],
            ),
            if (latestEntry != null) ...[
              SizedBox(height: Responsive.h(12)),
              _buildLatestMood(latestEntry, l10n),
            ],
          ],
        );
      },
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(Responsive.w(16)),
        child: Column(
          children: [
            Icon(icon, size: Responsive.w(32), color: color),
            SizedBox(height: Responsive.h(8)),
            Text(
              value,
              style: TextStyle(
                fontSize: Responsive.sp(24),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: Responsive.sp(14),
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLatestMood(MoodEntry entry, AppLocalizations l10n) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final emotionName = AppConstants.getEmotionName(entry.emotion, languageCode);
    final emoji = AppConstants.emotionEmojis[entry.emotion] ?? '😊';

    return Card(
      child: ListTile(
        leading: Text(
          emoji,
          style: TextStyle(fontSize: Responsive.sp(32)),
        ),
        title: Text('${l10n.latestEntry}: $emotionName'),
        subtitle: Text('${entry.formattedDate} в ${entry.formattedTime}'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF6C63FF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${entry.intensity}/10',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF6C63FF),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentEntries(AppLocalizations l10n) {
    return Consumer<MoodProvider>(
      builder: (context, moodProvider, child) {
        if (moodProvider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final entries = moodProvider.moodEntries.take(5).toList();

        if (entries.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  const Icon(
                    Icons.mood_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.noEntriesYet,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.startTrackingMood,
                    style: const TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.push('/add-mood'),
                    child: Text(l10n.createFirstEntry),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.recentEntries,
                  style: TextStyle(
                    fontSize: Responsive.sp(20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => context.push('/history'),
                  child: Text(l10n.allEntries),
                ),
              ],
            ),
            SizedBox(height: Responsive.h(12)),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: entries.length,
              separatorBuilder: (context, index) => SizedBox(height: Responsive.h(8)),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return _buildMoodEntryCard(entry);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildMoodEntryCard(MoodEntry entry) {
    final emotionName = AppConstants.emotionNamesRu[entry.emotion] ?? entry.emotion;
    final emoji = AppConstants.emotionEmojis[entry.emotion] ?? '😊';
    final color = Color(AppConstants.emotionColors[entry.emotion] ?? 0xFF6C63FF);

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Text(
            emoji,
            style: TextStyle(fontSize: Responsive.sp(24)),
          ),
        ),
        title: Text(
          emotionName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${entry.formattedDate} • ${entry.formattedTime}'),
        trailing: Chip(
          label: Text('${entry.intensity}/10'),
          backgroundColor: color.withOpacity(0.2),
        ),
        onTap: () => context.push('/mood-detail/${entry.id}'),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, AppLocalizations l10n) {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home),
          label: l10n.home,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.bar_chart),
          label: l10n.statistics,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.self_improvement),
          label: l10n.exercises,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person),
          label: l10n.profile,
        ),
      ],
      onTap: (index) {
        switch (index) {
          case 0:
            // Уже на главной
            break;
          case 1:
            context.push('/statistics');
            break;
          case 2:
            context.push('/exercises');
            break;
          case 3:
            context.push('/profile');
            break;
        }
      },
    );
  }
}
