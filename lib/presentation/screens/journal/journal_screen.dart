import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../providers/mood_provider.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../widgets/custom_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../mood/mood_detail_screen.dart';
import '../../../config/responsive.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final moodProvider = context.watch<MoodProvider>();
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final entries = moodProvider.moodEntries;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          l10n.journal,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black87),
          onPressed: () => context.pop(),
        ),
      ),
      body: entries.isEmpty
          ? _buildEmptyState(l10n)
          : ListView.builder(
              padding: EdgeInsets.all(Responsive.padding),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return FadeInUp(
                  delay: Duration(milliseconds: index * 50),
                  child: _buildJournalEntry(context, entry, l10n),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.book_outlined, size: Responsive.w(100), color: Colors.grey.withOpacity(0.5)),
          SizedBox(height: Responsive.h(24)),
          Text(
            l10n.noEntriesYet,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(20),
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          Text(
            l10n.addFirstMood,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(14),
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJournalEntry(BuildContext context, dynamic entry, AppLocalizations l10n) {
    final gradient = AppColors.getEmotionGradient(entry.emotion);
    final emoji = AppColors.getEmotionEmoji(entry.emotion);
    final languageCode = Localizations.localeOf(context).languageCode;
    
    return Container(
      margin: EdgeInsets.only(bottom: Responsive.h(16)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MoodDetailScreen(entry: entry),
              ),
            );
          },
          child: GlassmorphismCard(
            padding: EdgeInsets.all(Responsive.w(16)),
            child: Row(
              children: [
                // Эмоция
                Container(
                  width: Responsive.w(60),
                  height: Responsive.w(60),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      emoji,
                      style: TextStyle(fontSize: Responsive.sp(32)),
                    ),
                  ),
                ),
                SizedBox(width: Responsive.w(16)),
                
                // Инфо
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            DateFormat('d MMMM', languageCode).format(entry.entryDate),
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: Responsive.sp(16),
                            ),
                          ),
                          Text(
                            DateFormat('HH:mm').format(entry.entryTime),
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: Responsive.sp(12),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: Responsive.h(4)),
                      Text(
                        '${l10n.intensity}: ${entry.intensity}/10',
                        style: GoogleFonts.poppins(
                          color: gradient.first,
                          fontWeight: FontWeight.w600,
                          fontSize: Responsive.sp(13),
                        ),
                      ),
                      if (entry.note != null && entry.note!.isNotEmpty) ...[
                        SizedBox(height: Responsive.h(8)),
                        Text(
                          entry.note!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: Responsive.sp(14),
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
