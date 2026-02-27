import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';
import '../../providers/mood_provider.dart';
import '../../widgets/emotion_selector.dart';
import '../../../data/models/mood_entry_model.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/custom_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/constants.dart';
import '../../../config/responsive.dart';

/// Экран добавления настроения с multi-step формой
class AddMoodScreenNew extends StatefulWidget {
  final MoodEntry? entryToEdit;

  const AddMoodScreenNew({Key? key, this.entryToEdit}) : super(key: key);

  @override
  State<AddMoodScreenNew> createState() => _AddMoodScreenNewState();
}

class _AddMoodScreenNewState extends State<AddMoodScreenNew> {
  final PageController _pageController = PageController();
  final TextEditingController _noteController = TextEditingController();
  final ConfettiController _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  
  int _currentStep = 0;
  Emotion? _selectedEmotion;
  double _intensity = 5.0;
  final List<String> _selectedTags = [];
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    if (widget.entryToEdit != null) {
      _selectedEmotion = Emotions.all.firstWhere(
        (e) => e.name == widget.entryToEdit!.emotion,
        orElse: () => Emotions.all.first,
      );
      _intensity = widget.entryToEdit!.intensity.toDouble();
      _selectedTags.addAll(widget.entryToEdit!.tags);
      _noteController.text = widget.entryToEdit!.note ?? '';
    }
  }

  final List<String> _predefinedTags = [
    '#работа',
    '#семья',
    '#здоровье',
    '#друзья',
    '#хобби',
    '#спорт',
    '#учеба',
    '#отдых',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _noteController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      HapticFeedback.lightImpact();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      HapticFeedback.lightImpact();
    }
  }

  Future<void> _saveMood(AppLocalizations l10n) async {
    if (_selectedEmotion == null) return;

    setState(() => _isSaving = true);
    HapticFeedback.mediumImpact();

    try {
      final moodProvider = context.read<MoodProvider>();
      
      if (widget.entryToEdit != null) {
        final entry = widget.entryToEdit!.copyWith(
          emotion: _selectedEmotion!.name,
          intensity: _intensity.toInt(),
          note: _noteController.text.isEmpty ? null : _noteController.text,
          tags: _selectedTags,
        );
        await moodProvider.updateMoodEntry(entry.id, entry);
      } else {
        // Создаем объект MoodEntry
        final entry = MoodEntry(
          id: '', // Будет создан на сервере
          userId: '', // Будет заполнен на сервере
          emotion: _selectedEmotion!.name,
          intensity: _intensity.toInt(),
          note: _noteController.text.isEmpty ? null : _noteController.text,
          entryDate: DateTime.now(),
          entryTime: DateTime.now(),
          tags: _selectedTags,
        );
        await moodProvider.createMoodEntry(entry);
      }

      // Показываем конфетти
      _confettiController.play();
      
      // Ждем немного и возвращаемся
      await Future.delayed(const Duration(milliseconds: 1500));
      
      if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          // Если мы в IndexedStack и не можем выйти, сбрасываем состояние для следующей записи
          setState(() {
            _currentStep = 0;
            _selectedEmotion = null;
            _intensity = 5.0;
            _selectedTags.clear();
            _noteController.clear();
          });
          _pageController.jumpToPage(0);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.moodSaved)),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.error}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final List<String> localizedPredefinedTags = [
      l10n.tagWork,
      l10n.tagFamily,
      l10n.tagHealth,
      l10n.tagFriends,
      l10n.tagHobby,
      l10n.tagSport,
      l10n.tagStudy,
      l10n.tagRest,
    ];

    final List<String> localizedSuggestions = [
      l10n.suggestionWork,
      l10n.suggestionFamily,
      l10n.suggestionHealth,
      l10n.suggestionFriends,
    ];
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Header с прогресс баром
                _buildHeader(l10n),
                
                // Контент страниц
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildEmotionStep(l10n),
                      _buildIntensityStep(l10n),
                      _buildNoteStep(l10n, localizedSuggestions),
                      _buildTagsStep(l10n, localizedPredefinedTags),
                    ],
                  ),
                ),
                
                // Навигационные кнопки
                _buildNavigationButtons(l10n),
              ],
            ),
          ),
          
          // Конфетти
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Colors.red,
                Colors.blue,
                Colors.green,
                Colors.yellow,
                Colors.purple,
                Colors.orange,
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Header с прогресс баром
  Widget _buildHeader(AppLocalizations l10n) {
    return FadeInDown(
      child: Container(
        padding: EdgeInsets.all(Responsive.w(16)),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      // Если не можем выйти, просто сбрасываем к первому шагу
                      setState(() => _currentStep = 0);
                      _pageController.jumpToPage(0);
                    }
                  },
                ),
                Expanded(
                  child: Text(
                    widget.entryToEdit != null ? l10n.edit : l10n.addMood,
                    style: GoogleFonts.poppins(
                      fontSize: Responsive.sp(20),
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 48), // Для баланса
              ],
            ),
            SizedBox(height: Responsive.h(16)),
            // Прогресс бар
            Row(
              children: List.generate(4, (index) {
                final isActive = index <= _currentStep;
                return Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(
                      right: index < 3 ? 8 : 0,
                    ),
                    decoration: BoxDecoration(
                      gradient: isActive
                          ? LinearGradient(
                              colors: AppColors.primaryGradient,
                            )
                          : null,
                      color: isActive ? null : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  /// Шаг 1: Выбор эмоции
  Widget _buildEmotionStep(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text(
              l10n.howIsYourMood,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(28),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              l10n.chooseEmotion,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(14),
                color: Colors.grey,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(24)),
          EmotionSelector(
            selectedEmotion: _selectedEmotion,
            onEmotionSelected: (emotion) {
              setState(() => _selectedEmotion = emotion);
              HapticFeedback.mediumImpact();
              // Автоматически переходим к следующему шагу
              Future.delayed(const Duration(milliseconds: 500), _nextStep);
            },
          ),
        ],
      ),
    );
  }

  /// Шаг 2: Интенсивность
  Widget _buildIntensityStep(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text(
              l10n.howStrong,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(28),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              l10n.rateIntensity,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(14),
                color: Colors.grey,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(48)),
          
          // Большой emoji с анимацией размера
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 1.0, end: _intensity / 10),
              duration: const Duration(milliseconds: 300),
              builder: (context, scale, child) {
                return Transform.scale(
                  scale: 0.5 + (scale * 0.5),
                  child: Text(
                    _selectedEmotion?.emoji ?? '😊',
                    style: TextStyle(fontSize: Responsive.sp(100)), // Reduced from 120
                  ),
                );
              },
            ),
          ),
          
          SizedBox(height: Responsive.h(32)), // Reduced from 48
          
          // Значение интенсивности
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _selectedEmotion?.gradient ?? AppColors.primaryGradient,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: (_selectedEmotion?.gradient.first ?? AppColors.primaryGradient.first)
                        .withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Text(
                '${_intensity.toInt()}/10',
                style: GoogleFonts.poppins(
                  fontSize: Responsive.sp(24), // Reduced from 32
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          
          SizedBox(height: Responsive.h(24)), // Reduced from 32
          
          // Слайдер с градиентом
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 8,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 16),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 28),
              activeTrackColor: _selectedEmotion?.gradient.first ?? AppColors.primaryGradient.first,
              inactiveTrackColor: Colors.grey.shade300,
              thumbColor: _selectedEmotion?.gradient.first ?? AppColors.primaryGradient.first,
              overlayColor: (_selectedEmotion?.gradient.first ?? AppColors.primaryGradient.first)
                  .withOpacity(0.2),
            ),
            child: Slider(
              value: _intensity,
              min: 1,
              max: 10,
              divisions: 9,
              onChanged: (value) {
                setState(() => _intensity = value);
                HapticFeedback.selectionClick();
              },
            ),
          ),
          
          // Подписи
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.weak,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  l10n.strong,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Шаг 3: Заметка
  Widget _buildNoteStep(AppLocalizations l10n, List<String> localizedSuggestions) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text(
              l10n.whatHappened,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(28),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              l10n.tellAboutFeeling,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(14),
                color: Colors.grey,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(24)),
          
          // Текстовое поле с glassmorphism
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: TextField(
                controller: _noteController,
                maxLines: 8,
                maxLength: 500,
                decoration: InputDecoration(
                  hintText: l10n.writeAboutSoul,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.transparent,
                  contentPadding: const EdgeInsets.all(20),
                ),
                style: GoogleFonts.poppins(fontSize: 14),
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Suggestion chips
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: localizedSuggestions.map((suggestion) {
                return ActionChip(
                  label: Text(suggestion),
                  onPressed: () {
                    final currentText = _noteController.text;
                    _noteController.text = currentText.isEmpty
                        ? suggestion
                        : '$currentText $suggestion';
                  },
                  backgroundColor: Theme.of(context).cardColor,
                  side: BorderSide(color: Colors.grey.shade300),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// Шаг 4: Теги
  Widget _buildTagsStep(AppLocalizations l10n, List<String> localizedPredefinedTags) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text(
              l10n.addTags,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(28),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              l10n.chooseCategories,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(14),
                color: Colors.grey,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(24)),
          
          // Теги
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: localizedPredefinedTags.map((tag) {
                final isSelected = _selectedTags.contains(tag);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _selectedTags.remove(tag);
                      } else {
                        _selectedTags.add(tag);
                      }
                    });
                    HapticFeedback.selectionClick();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                              colors: _selectedEmotion?.gradient ?? AppColors.primaryGradient,
                            )
                          : null,
                      color: isSelected ? null : Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: (_selectedEmotion?.gradient.first ??
                                        AppColors.primaryGradient.first)
                                    .withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : (Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black87),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// Навигационные кнопки
  Widget _buildNavigationButtons(AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Row(
        children: [
          // Кнопка "Назад"
          if (_currentStep > 0)
            Expanded(
              child: GradientOutlinedButton(
                text: l10n.back,
                onPressed: _previousStep,
                gradient: AppColors.primaryGradient,
                icon: Icons.arrow_back,
              ),
            ),
          
          if (_currentStep > 0) const SizedBox(width: 16),
          
          // Кнопка "Далее" или "Сохранить"
          Expanded(
            flex: _currentStep == 0 ? 1 : 1,
            child: GradientButton(
              text: _currentStep == 3 ? l10n.save : l10n.next,
              onPressed: _currentStep == 3 ? () => _saveMood(l10n) : _nextStep,
              gradient: _selectedEmotion?.gradient ?? AppColors.primaryGradient,
              icon: _currentStep == 3 ? Icons.check : Icons.arrow_forward,
              isLoading: _isSaving,
              enabled: _currentStep == 0 ? _selectedEmotion != null : true,
            ),
          ),
        ],
      ),
    );
  }
}

