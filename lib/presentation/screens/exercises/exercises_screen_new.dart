import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/custom_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

/// Экран упражнений для релаксации и медитации
class ExercisesScreenNew extends StatelessWidget {
  const ExercisesScreenNew({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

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
                l10n.exercises,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: AppColors.meditationGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          // Дыхательные упражнения
          SliverToBoxAdapter(
            child: _buildCategory(
              context,
              l10n.breathingExercises,
              Icons.air,
              AppColors.breathingGradient,
              [
                _Exercise(
                  title: l10n.squareBreathing,
                  duration: '5 ${l10n.minutes}',
                  description: l10n.squareBreathingDesc,
                  difficulty: l10n.easy,
                ),
                _Exercise(
                  title: l10n.technique478,
                  duration: '3 ${l10n.minutes}',
                  description: l10n.technique478Desc,
                  difficulty: l10n.medium,
                ),
                _Exercise(
                  title: l10n.deepBreathing,
                  duration: '10 ${l10n.minutes}',
                  description: l10n.deepBreathingDesc,
                  difficulty: l10n.easy,
                ),
              ],
              l10n,
            ),
          ),

          // Медитация
          SliverToBoxAdapter(
            child: _buildCategory(
              context,
              l10n.meditation,
              Icons.self_improvement,
              AppColors.meditationGradient,
              [
                _Exercise(
                  title: l10n.bodyScan,
                  duration: '10 ${l10n.minutes}',
                  description: l10n.bodyScanDesc,
                  difficulty: l10n.medium,
                ),
                _Exercise(
                  title: l10n.mindfulness,
                  duration: '5 ${l10n.minutes}',
                  description: l10n.mindfulnessDesc,
                  difficulty: l10n.easy,
                ),
                _Exercise(
                  title: l10n.lovingKindness,
                  duration: '15 ${l10n.minutes}',
                  description: l10n.lovingKindnessDesc,
                  difficulty: l10n.medium,
                ),
              ],
              l10n,
            ),
          ),

          // Релаксация
          SliverToBoxAdapter(
            child: _buildCategory(
              context,
              l10n.relaxation,
              Icons.spa,
              AppColors.relaxationGradient,
              [
                _Exercise(
                  title: l10n.progressiveRelaxation,
                  duration: '15 ${l10n.minutes}',
                  description: l10n.progressiveRelaxationDesc,
                  difficulty: l10n.medium,
                ),
                _Exercise(
                  title: l10n.visualization,
                  duration: '10 ${l10n.minutes}',
                  description: l10n.visualizationDesc,
                  difficulty: l10n.easy,
                ),
                _Exercise(
                  title: l10n.yogaNidra,
                  duration: '20 ${l10n.minutes}',
                  description: l10n.yogaNidraDesc,
                  difficulty: l10n.hard,
                ),
              ],
              l10n,
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: Responsive.h(100)),
          ),
        ],
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    String title,
    IconData icon,
    List<Color> gradient,
    List<_Exercise> exercises,
    AppLocalizations l10n,
  ) {
    return Padding(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(Responsive.w(12)),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradient),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.white, size: Responsive.w(24)),
                ),
                SizedBox(width: Responsive.w(12)),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: Responsive.h(16)),
          ...exercises.asMap().entries.map((entry) {
            final index = entry.key;
            final exercise = entry.value;
            return FadeInUp(
              delay: Duration(milliseconds: 200 + (index * 100)),
              child: _ExerciseCard(
                exercise: exercise,
                gradient: gradient,
                onTap: () => _startExercise(context, exercise, gradient, l10n),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  void _startExercise(BuildContext context, _Exercise exercise, List<Color> gradient, AppLocalizations l10n) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _ExercisePlayerScreen(
          exercise: exercise,
          gradient: gradient,
          l10n: l10n,
        ),
      ),
    );
  }
}

/// Модель упражнения
class _Exercise {
  final String title;
  final String duration;
  final String description;
  final String difficulty;

  const _Exercise({
    required this.title,
    required this.duration,
    required this.description,
    required this.difficulty,
  });
}

/// Карточка упражнения
class _ExerciseCard extends StatelessWidget {
  final _Exercise exercise;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _ExerciseCard({
    Key? key,
    required this.exercise,
    required this.gradient,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      margin: EdgeInsets.only(bottom: Responsive.h(12)),
      child: Row(
        children: [
          Container(
            width: Responsive.w(60),
            height: Responsive.w(60),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.play_arrow,
              color: Colors.white,
              size: Responsive.w(32),
            ),
          ),
          SizedBox(width: Responsive.w(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.title,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(16),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: Responsive.h(4)),
                Text(
                  exercise.description,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(12),
                    color: Colors.grey,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: Responsive.h(8)),
                Row(
                  children: [
                    _buildBadge(exercise.duration, Icons.timer),
                    SizedBox(width: Responsive.w(8)),
                    _buildBadge(exercise.difficulty, Icons.trending_up),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Responsive.w(8), vertical: Responsive.h(4)),
      decoration: BoxDecoration(
        color: gradient.first.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: Responsive.w(12), color: gradient.first),
          SizedBox(width: Responsive.w(4)),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(10),
              color: gradient.first,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Экран проигрывателя упражнения
class _ExercisePlayerScreen extends StatefulWidget {
  final _Exercise exercise;
  final List<Color> gradient;
  final AppLocalizations l10n;

  const _ExercisePlayerScreen({
    Key? key,
    required this.exercise,
    required this.gradient,
    required this.l10n,
  }) : super(key: key);

  @override
  State<_ExercisePlayerScreen> createState() => _ExercisePlayerScreenState();
}

class _ExercisePlayerScreenState extends State<_ExercisePlayerScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: widget.gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(Responsive.w(16)),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        widget.exercise.title,
                        style: GoogleFonts.poppins(
                          fontSize: Responsive.sp(20),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(width: Responsive.w(48)),
                  ],
                ),
              ),

              const Spacer(),

              // Анимированный круг
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: 1.0 + (_controller.value * 0.3),
                    child: Container(
                      width: Responsive.w(200),
                      height: Responsive.w(200),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.3),
                      ),
                      child: Center(
                        child: Container(
                          width: Responsive.w(150),
                          height: Responsive.w(150),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Text(
                              _isPlaying ? widget.l10n.inhale : widget.l10n.start,
                              style: GoogleFonts.poppins(
                                fontSize: Responsive.sp(24),
                                fontWeight: FontWeight.bold,
                                color: widget.gradient.first,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const Spacer(),

              // Инструкции
              Padding(
                padding: EdgeInsets.all(Responsive.w(32)),
                child: Text(
                  widget.exercise.description,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(16),
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // Кнопка Play/Pause
              Padding(
                padding: EdgeInsets.all(Responsive.w(32)),
                child: GestureDetector(
                  onTap: _togglePlay,
                  child: Container(
                    width: Responsive.w(80),
                    height: Responsive.w(80),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      size: Responsive.w(40),
                      color: widget.gradient.first,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
