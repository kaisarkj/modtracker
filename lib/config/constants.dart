// Константы приложения MoodTracker
class AppConstants {
  // API конфигурация
  static const String baseUrl = 'http://localhost:3000/api';
  
  // Endpoints
  static const String authEndpoint = '/auth';
  static const String moodsEndpoint = '/moods';
  static const String statisticsEndpoint = '/statistics';
  static const String remindersEndpoint = '/reminders';
  
  // Ключи для локального хранилища
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String languageKey = 'app_language';
  
  // Эмоции
  static const List<String> emotions = [
    'joy',      // Радость
    'sadness',  // Грусть
    'anxiety',  // Тревога
    'calm',     // Спокойствие
    'anger',    // Гнев
  ];
  
  // Маппинг эмоций на русский
  static const Map<String, String> emotionNamesRu = {
    'happy': 'Радость',
    'joy': 'Радость',
    'sad': 'Грусть',
    'sadness': 'Грусть',
    'anxious': 'Тревога',
    'anxiety': 'Тревога',
    'calm': 'Спокойствие',
    'angry': 'Гнев',
    'anger': 'Гнев',
    'neutral': 'Нейтрально',
  };
  
  // Маппинг эмоций на казахский
  static const Map<String, String> emotionNamesKk = {
    'happy': 'Қуаныш',
    'joy': 'Қуаныш',
    'sad': 'Қайғы',
    'sadness': 'Қайғы',
    'anxious': 'Алаңдаушылық',
    'anxiety': 'Алаңдаушылық',
    'calm': 'Тыныштық',
    'angry': 'Ашу',
    'anger': 'Ашу',
    'neutral': 'Бейтарап',
  };
  
  // Цвета эмоций
  static const Map<String, int> emotionColors = {
    'joy': 0xFFFFD700,      // Золотой
    'sadness': 0xFF4169E1,  // Королевский синий
    'anxiety': 0xFFFF6347,  // Томатный
    'calm': 0xFF90EE90,     // Светло-зеленый
    'anger': 0xFFDC143C,    // Малиновый
  };
  
  // Иконки эмоций (Unicode)
  static const Map<String, String> emotionEmojis = {
    'joy': '😊',
    'sadness': '😢',
    'anxiety': '😰',
    'calm': '😌',
    'anger': '😠',
  };
  
  // Периоды для статистики
  static const List<String> statisticsPeriods = ['week', 'month', 'year'];
  
  // Названия периодов на русском
  static const Map<String, String> periodNamesRu = {
    'week': 'Неделя',
    'month': 'Месяц',
    'year': 'Год',
  };
  
  // Названия периодов на казахском
  static const Map<String, String> periodNamesKk = {
    'week': 'Апта',
    'month': 'Ай',
    'year': 'Жыл',
  };
  
  // Таймауты
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Получить название эмоции в зависимости от локали
  static String getEmotionName(String emotion, String languageCode) {
    if (languageCode == 'kk') {
      return emotionNamesKk[emotion] ?? emotion;
    }
    return emotionNamesRu[emotion] ?? emotion;
  }

  // Получить название периода в зависимости от локали
  static String getPeriodName(String period, String languageCode) {
    if (languageCode == 'kk') {
      return periodNamesKk[period] ?? period;
    }
    return periodNamesRu[period] ?? period;
  }
}
