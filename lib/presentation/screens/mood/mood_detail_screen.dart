import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../providers/mood_provider.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../widgets/gradient_button.dart';
import '../../../config/colors.dart';
import '../../../data/models/mood_entry_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/constants.dart';
import 'add_mood_screen_new.dart';

/// Экран детального просмотра записи настроения
class MoodDetailScreen extends StatelessWidget {
  final MoodEntry entry;

  const MoodDetailScreen({
    Key? key,
    required this.entry,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;
    final emotionName = AppConstants.getEmotionName(entry.emotion, languageCode);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradient = AppColors.getEmotionGradient(entry.emotion);
    final emoji = AppColors.getEmotionEmoji(entry.emotion);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: CustomScrollView(
        slivers: [
          // App Bar с градиентом
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Большой emoji
                      FadeInDown(
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 74),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Название эмоции
                      FadeInUp(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            emotionName,
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Контент
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Дата и время
                  FadeInUp(
                    delay: const Duration(milliseconds: 100),
                    child: _buildInfoCard(
                      context,
                      Icons.calendar_today,
                      l10n.dateTime,
                      '${DateFormat('dd MMMM yyyy', languageCode).format(entry.entryDate)}\n${DateFormat('HH:mm').format(entry.entryTime)}',
                      gradient,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Интенсивность
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildIntensityCard(context, gradient, l10n),
                  ),

                  const SizedBox(height: 16),

                  // Заметка
                  if (entry.note != null && entry.note!.isNotEmpty)
                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: _buildNoteCard(context, gradient, l10n),
                    ),

                  if (entry.note != null && entry.note!.isNotEmpty)
                    const SizedBox(height: 16),

                  // Теги
                  if (entry.tags.isNotEmpty)
                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      child: _buildTagsCard(context, gradient, l10n),
                    ),

                  if (entry.tags.isNotEmpty)
                    const SizedBox(height: 16),

                  // Кнопки действий
                  FadeInUp(
                    delay: const Duration(milliseconds: 500),
                    child: _buildActionButtons(context, gradient, l10n),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Карточка с информацией
  Widget _buildInfoCard(
    BuildContext context,
    IconData icon,
    String title,
    String content,
    List<Color> gradient,
  ) {
    return CustomCard(
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Карточка интенсивности
  Widget _buildIntensityCard(BuildContext context, List<Color> gradient, AppLocalizations l10n) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.trending_up, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.intensity,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${entry.intensity}/10',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Прогресс бар
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: entry.intensity / 10,
              minHeight: 10,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(gradient.first),
            ),
          ),
        ],
      ),
    );
  }

  /// Карточка заметки
  Widget _buildNoteCard(BuildContext context, List<Color> gradient, AppLocalizations l10n) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.note_outlined, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                l10n.note,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            entry.note!,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  /// Карточка тегов
  Widget _buildTagsCard(BuildContext context, List<Color> gradient, AppLocalizations l10n) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.label_outline, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                l10n.tags,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: entry.tags.map((tag) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tag,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// Кнопки действий
  Widget _buildActionButtons(BuildContext context, List<Color> gradient, AppLocalizations l10n) {
    return Row(
      children: [
        Expanded(
          child: GradientButton(
            text: l10n.edit,
            icon: Icons.edit,
            gradient: gradient,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddMoodScreenNew(entryToEdit: entry),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        GradientButton(
          text: '',
          icon: Icons.delete,
          gradient: AppColors.dangerGradient,
          onPressed: () => _showDeleteDialog(context, l10n),
        ),
      ],
    );
  }

  /// Диалог удаления
  void _showDeleteDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.deleteConfirmTitle,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Text(
          l10n.deleteConfirmDesc,
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              final moodProvider = context.read<MoodProvider>();
              await moodProvider.deleteMoodEntry(entry.id);
              if (context.mounted) {
                Navigator.pop(context); // Закрыть диалог
                Navigator.pop(context); // Вернуться назад
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.entryDeleted)),
                );
              }
            },
            child: Text(
              l10n.delete,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  /// Удалено _getEmotionName так как теперь используем AppConstants.getEmotionName
}
