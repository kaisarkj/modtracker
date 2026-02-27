import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../config/colors.dart';

/// Модель эмоции
class Emotion {
  final String name;
  final String nameRu;
  final String nameKk;
  final String emoji;
  final List<Color> gradient;
  
  const Emotion({
    required this.name,
    required this.nameRu,
    required this.nameKk,
    required this.emoji,
    required this.gradient,
  });
}

/// Список доступных эмоций
class Emotions {
  static const List<Emotion> all = [
    Emotion(
      name: 'happy',
      nameRu: 'Счастлив',
      nameKk: 'Бақытты',
      emoji: '😊',
      gradient: AppColors.happyGradient,
    ),
    Emotion(
      name: 'sad',
      nameRu: 'Грустный',
      nameKk: 'Қайғылы',
      emoji: '😢',
      gradient: AppColors.sadGradient,
    ),
    Emotion(
      name: 'anxious',
      nameRu: 'Тревожный',
      nameKk: 'Алаңдаушы',
      emoji: '😰',
      gradient: AppColors.anxiousGradient,
    ),
    Emotion(
      name: 'calm',
      nameRu: 'Спокойный',
      nameKk: 'Тыныш',
      emoji: '😌',
      gradient: AppColors.calmGradient,
    ),
    Emotion(
      name: 'angry',
      nameRu: 'Злой',
      nameKk: 'Ашулы',
      emoji: '😠',
      gradient: AppColors.angryGradient,
    ),
    Emotion(
      name: 'neutral',
      nameRu: 'Нейтральный',
      nameKk: 'Бейтарап',
      emoji: '😐',
      gradient: AppColors.neutralGradient,
    ),
  ];
}

/// Анимированный селектор эмоций
class EmotionSelector extends StatefulWidget {
  final Function(Emotion) onEmotionSelected;
  final Emotion? selectedEmotion;
  final String? locale;
  
  const EmotionSelector({
    Key? key,
    required this.onEmotionSelected,
    this.selectedEmotion,
    this.locale,
  }) : super(key: key);

  @override
  State<EmotionSelector> createState() => _EmotionSelectorState();
}

class _EmotionSelectorState extends State<EmotionSelector> {
  Emotion? _selectedEmotion;

  @override
  void initState() {
    super.initState();
    _selectedEmotion = widget.selectedEmotion;
  }

  String _getEmotionName(Emotion emotion) {
    final effectiveLocale = widget.locale ?? Localizations.localeOf(context).languageCode;
    switch (effectiveLocale) {
      case 'kk':
        return emotion.nameKk;
      case 'ru':
      default:
        return emotion.nameRu;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.95,
      ),
      itemCount: Emotions.all.length,
      itemBuilder: (context, index) {
        final emotion = Emotions.all[index];
        final isSelected = _selectedEmotion?.name == emotion.name;
        
        return BounceInUp(
          duration: const Duration(milliseconds: 500),
          delay: Duration(milliseconds: index * 100),
          child: EmotionCard(
            emotion: emotion,
            isSelected: isSelected,
            emotionName: _getEmotionName(emotion),
            onTap: () {
              HapticFeedback.mediumImpact();
              setState(() {
                _selectedEmotion = emotion;
              });
              widget.onEmotionSelected(emotion);
            },
          ),
        );
      },
    );
  }
}

/// Карточка эмоции с анимацией
class EmotionCard extends StatefulWidget {
  final Emotion emotion;
  final bool isSelected;
  final String emotionName;
  final VoidCallback onTap;
  
  const EmotionCard({
    Key? key,
    required this.emotion,
    required this.isSelected,
    required this.emotionName,
    required this.onTap,
  }) : super(key: key);

  @override
  State<EmotionCard> createState() => _EmotionCardState();
}

class _EmotionCardState extends State<EmotionCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _controller.forward();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _controller.reverse();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.emotion.gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: widget.isSelected
                ? Border.all(
                    color: Colors.white,
                    width: 3,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                color: widget.emotion.gradient.first.withOpacity(0.4),
                blurRadius: widget.isSelected ? 20 : 12,
                offset: Offset(0, widget.isSelected ? 8 : 6),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: widget.onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Emoji с анимацией
                    TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 1.0,
                        end: widget.isSelected ? 1.2 : 1.0,
                      ),
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.elasticOut,
                      builder: (context, scale, child) {
                        return Transform.scale(
                          scale: scale,
                          child: Text(
                            widget.emotion.emoji,
                            style: const TextStyle(fontSize: 40),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    // Название эмоции
                    Text(
                      widget.emotionName,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    // Галочка для выбранной эмоции
                    if (widget.isSelected) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check,
                          size: 16,
                          color: widget.emotion.gradient.first,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Компактный селектор эмоций (горизонтальный)
class CompactEmotionSelector extends StatelessWidget {
  final Function(Emotion) onEmotionSelected;
  final Emotion? selectedEmotion;
  
  const CompactEmotionSelector({
    Key? key,
    required this.onEmotionSelected,
    this.selectedEmotion,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: Emotions.all.length,
        itemBuilder: (context, index) {
          final emotion = Emotions.all[index];
          final isSelected = selectedEmotion?.name == emotion.name;
          
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                onEmotionSelected(emotion);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 70,
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: emotion.gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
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
                            color: emotion.gradient.first.withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : [],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      emotion.emoji,
                      style: TextStyle(
                        fontSize: isSelected ? 32 : 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
