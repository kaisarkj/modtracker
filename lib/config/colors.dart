import 'package:flutter/material.dart';

/// Цвета и градиенты для приложения MoodTracker
/// Современный дизайн с яркими акцентами и плавными переходами
class AppColors {
  // ============ СВЕТЛАЯ ТЕМА ============
  
  // Основные цвета
  static const Color lightBackground = Color(0xFFF8F9FF);
  static const Color lightCardBackground = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF1A1A2E);
  static const Color lightTextSecondary = Color(0xFF6C757D);
  static const Color lightAccent = Color(0xFF667EEA);
  
  // ============ ТЕМНАЯ ТЕМА ============
  
  static const Color darkBackground = Color(0xFF0F0F1E);
  static const Color darkCardBackground = Color(0xFF1A1A2E);
  static const Color darkSurface = Color(0xFF16213E);
  static const Color darkTextPrimary = Color(0xFFE4E4E7);
  static const Color darkTextSecondary = Color(0xFFA1A1AA);
  static const Color darkAccent = Color(0xFF8B7EF8);
  
  // ============ ГРАДИЕНТЫ ============
  
  // Основной градиент (фиолетовый)
  static const List<Color> primaryGradient = [
    Color(0xFF667EEA),
    Color(0xFF764BA2),
  ];
  
  // Вторичный градиент (розово-красный)
  static const List<Color> secondaryGradient = [
    Color(0xFFF093FB),
    Color(0xFFF5576C),
  ];
  
  // Градиент успеха (голубой)
  static const List<Color> successGradient = [
    Color(0xFF4FACFE),
    Color(0xFF00F2FE),
  ];
  
  // Градиент предупреждения (желто-розовый)
  static const List<Color> warningGradient = [
    Color(0xFFFA709A),
    Color(0xFFFEE140),
  ];
  
  // Градиент для упражнений
  static const List<Color> exerciseGradient = [
    Color(0xFF30CFD0),
    Color(0xFF330867),
  ];
  
  // Градиент для выхода
  static const List<Color> dangerGradient = [
    Color(0xFFFF5757),
    Color(0xFFE94B3C),
  ];
  
  // ============ ЦВЕТА ЭМОЦИЙ ============
  
  // Счастье - желтый
  static const Color happyColor = Color(0xFFFFD93D);
  static const List<Color> happyGradient = [
    Color(0xFFFFD93D),
    Color(0xFFFFA500),
  ];
  
  // Грусть - синий
  static const Color sadColor = Color(0xFF6C9BCF);
  static const List<Color> sadGradient = [
    Color(0xFF6C9BCF),
    Color(0xFF4A90E2),
  ];
  
  // Тревога - розовый
  static const Color anxiousColor = Color(0xFFFF6B9D);
  static const List<Color> anxiousGradient = [
    Color(0xFFFF6B9D),
    Color(0xFFC44569),
  ];
  
  // Спокойствие - мятный
  static const Color calmColor = Color(0xFF95E1D3);
  static const List<Color> calmGradient = [
    Color(0xFF95E1D3),
    Color(0xFF38ADA9),
  ];
  
  // Злость - красный
  static const Color angryColor = Color(0xFFFF5757);
  static const List<Color> angryGradient = [
    Color(0xFFFF5757),
    Color(0xFFE94B3C),
  ];
  
  // Нейтральное - серый
  static const Color neutralColor = Color(0xFFB8B8D1);
  static const List<Color> neutralGradient = [
    Color(0xFFB8B8D1),
    Color(0xFF9B9BB7),
  ];
  
  // ============ ДОПОЛНИТЕЛЬНЫЕ ГРАДИЕНТЫ ============
  
  // Градиент для Hero секции
  static const List<Color> heroGradient = [
    Color(0xFF667EEA),
    Color(0xFF764BA2),
    Color(0xFFF093FB),
  ];
  
  // Градиент для статистики
  static const List<Color> statsGradient = [
    Color(0xFF4FACFE),
    Color(0xFF00F2FE),
  ];
  
  // Градиент для медитации
  static const List<Color> meditationGradient = [
    Color(0xFF667EEA),
    Color(0xFF764BA2),
  ];
  
  // Градиент для дыхания
  static const List<Color> breathingGradient = [
    Color(0xFF4FACFE),
    Color(0xFF00F2FE),
  ];
  
  // Градиент для релаксации
  static const List<Color> relaxationGradient = [
    Color(0xFFFA709A),
    Color(0xFFFEE140),
  ];
  
  // ============ ВСПОМОГАТЕЛЬНЫЕ МЕТОДЫ ============
  
  /// Получить LinearGradient из списка цветов
  static LinearGradient getLinearGradient(
    List<Color> colors, {
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      colors: colors,
      begin: begin,
      end: end,
    );
  }
  
  /// Получить RadialGradient из списка цветов
  static RadialGradient getRadialGradient(
    List<Color> colors, {
    AlignmentGeometry center = Alignment.center,
  }) {
    return RadialGradient(
      colors: colors,
      center: center,
    );
  }
  
  /// Получить SweepGradient из списка цветов
  static SweepGradient getSweepGradient(
    List<Color> colors, {
    AlignmentGeometry center = Alignment.center,
  }) {
    return SweepGradient(
      colors: colors,
      center: center,
    );
  }
  
  /// Получить цвет эмоции по названию
  static Color getEmotionColor(String emotion) {
    switch (emotion.toLowerCase()) {
      case 'happy':
      case 'счастлив':
      case 'счастливый':
      case 'бақытты':
        return happyColor;
      case 'sad':
      case 'грустный':
      case 'грусть':
      case 'қайғылы':
        return sadColor;
      case 'anxious':
      case 'тревожный':
      case 'тревога':
      case 'алаңдаушы':
        return anxiousColor;
      case 'calm':
      case 'спокойный':
      case 'спокойствие':
      case 'тыныш':
        return calmColor;
      case 'angry':
      case 'злой':
      case 'злость':
      case 'ашулы':
        return angryColor;
      default:
        return neutralColor;
    }
  }
  
  /// Получить градиент эмоции по названию
  static List<Color> getEmotionGradient(String emotion) {
    switch (emotion.toLowerCase()) {
      case 'happy':
      case 'счастлив':
      case 'счастливый':
      case 'бақытты':
        return happyGradient;
      case 'sad':
      case 'грустный':
      case 'грусть':
      case 'қайғылы':
        return sadGradient;
      case 'anxious':
      case 'тревожный':
      case 'тревога':
      case 'алаңдаушы':
        return anxiousGradient;
      case 'calm':
      case 'спокойный':
      case 'спокойствие':
      case 'тыныш':
        return calmGradient;
      case 'angry':
      case 'злой':
      case 'злость':
      case 'ашулы':
        return angryGradient;
      default:
        return neutralGradient;
    }
  }
  
  /// Получить emoji эмоции
  static String getEmotionEmoji(String emotion) {
    switch (emotion.toLowerCase()) {
      case 'happy':
      case 'счастлив':
      case 'счастливый':
      case 'бақытты':
        return '😊';
      case 'sad':
      case 'грустный':
      case 'грусть':
      case 'қайғылы':
        return '😢';
      case 'anxious':
      case 'тревожный':
      case 'тревога':
      case 'алаңдаушы':
        return '😰';
      case 'calm':
      case 'спокойный':
      case 'спокойствие':
      case 'тыныш':
        return '😌';
      case 'angry':
      case 'злой':
      case 'злость':
      case 'ашулы':
        return '😠';
      default:
        return '😐';
    }
  }
}

/// Расширение для создания градиентных BoxDecoration
extension GradientExtension on List<Color> {
  BoxDecoration toBoxDecoration({
    double borderRadius = 16,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: this,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: boxShadow,
    );
  }
  
  LinearGradient toLinearGradient({
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      colors: this,
      begin: begin,
      end: end,
    );
  }
}
