// Главный файл тестов - запуск всех тестов проекта MoodTracker
// Этот файл импортирует и запускает все unit-тесты приложения

import 'package:flutter_test/flutter_test.dart';

// Тестовые модули
import 'models/mood_entry_model_test.dart' as mood_entry_tests;
import 'models/user_model_test.dart' as user_tests;
import 'models/reminder_model_test.dart' as reminder_tests;
import 'config/constants_test.dart' as constants_tests;
import 'services/api_service_test.dart' as api_service_tests;

void main() {
  group('🌈 MoodTracker - Все тесты', () {
    group('📦 Модели данных', () {
      mood_entry_tests.main();
      user_tests.main();
      reminder_tests.main();
    });

    group('⚙️ Конфигурация', () {
      constants_tests.main();
    });

    group('🌐 Сервисы', () {
      api_service_tests.main();
    });
  });
}
