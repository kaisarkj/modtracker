// Тесты для AppConstants
import 'package:flutter_test/flutter_test.dart';
import 'package:kais/config/constants.dart';

void main() {
  group('AppConstants Tests', () {
    // ==================== Проверка констант ====================
    group('Конфигурация', () {
      test('baseUrl должен быть корректным', () {
        expect(AppConstants.baseUrl, isNotEmpty);
        expect(AppConstants.baseUrl, contains('http'));
      });

      test('все endpoint-ы должны начинаться с /', () {
        expect(AppConstants.authEndpoint, startsWith('/'));
        expect(AppConstants.moodsEndpoint, startsWith('/'));
        expect(AppConstants.statisticsEndpoint, startsWith('/'));
        expect(AppConstants.remindersEndpoint, startsWith('/'));
      });

      test('ключи хранилища должны быть определены', () {
        expect(AppConstants.tokenKey, isNotEmpty);
        expect(AppConstants.userIdKey, isNotEmpty);
        expect(AppConstants.languageKey, isNotEmpty);
      });
    });

    // ==================== Эмоции ====================
    group('Эмоции', () {
      test('должно быть 5 основных эмоций', () {
        expect(AppConstants.emotions.length, equals(5));
      });

      test('должны содержать все необходимые эмоции', () {
        expect(AppConstants.emotions, contains('joy'));
        expect(AppConstants.emotions, contains('sadness'));
        expect(AppConstants.emotions, contains('anxiety'));
        expect(AppConstants.emotions, contains('calm'));
        expect(AppConstants.emotions, contains('anger'));
      });

      test('все эмоции должны иметь русские названия', () {
        for (final emotion in AppConstants.emotions) {
          expect(
            AppConstants.emotionNamesRu.containsKey(emotion),
            isTrue,
            reason: 'Эмоция "$emotion" должна иметь русское название',
          );
        }
      });

      test('все эмоции должны иметь казахские названия', () {
        for (final emotion in AppConstants.emotions) {
          expect(
            AppConstants.emotionNamesKk.containsKey(emotion),
            isTrue,
            reason: 'Эмоция "$emotion" должна иметь казахское название',
          );
        }
      });

      test('все эмоции должны иметь цвета', () {
        for (final emotion in AppConstants.emotions) {
          expect(
            AppConstants.emotionColors.containsKey(emotion),
            isTrue,
            reason: 'Эмоция "$emotion" должна иметь цвет',
          );
        }
      });

      test('все эмоции должны иметь эмодзи', () {
        for (final emotion in AppConstants.emotions) {
          expect(
            AppConstants.emotionEmojis.containsKey(emotion),
            isTrue,
            reason: 'Эмоция "$emotion" должна иметь эмодзи',
          );
        }
      });
    });

    // ==================== getEmotionName ====================
    group('getEmotionName', () {
      test('должен возвращать русское название для languageCode "ru"', () {
        expect(AppConstants.getEmotionName('joy', 'ru'), equals('Радость'));
        expect(AppConstants.getEmotionName('sadness', 'ru'), equals('Грусть'));
        expect(AppConstants.getEmotionName('anxiety', 'ru'), equals('Тревога'));
        expect(AppConstants.getEmotionName('calm', 'ru'), equals('Спокойствие'));
        expect(AppConstants.getEmotionName('anger', 'ru'), equals('Гнев'));
      });

      test('должен возвращать казахское название для languageCode "kk"', () {
        expect(AppConstants.getEmotionName('joy', 'kk'), equals('Қуаныш'));
        expect(AppConstants.getEmotionName('sadness', 'kk'), equals('Қайғы'));
        expect(AppConstants.getEmotionName('anxiety', 'kk'), equals('Алаңдаушылық'));
        expect(AppConstants.getEmotionName('calm', 'kk'), equals('Тыныштық'));
        expect(AppConstants.getEmotionName('anger', 'kk'), equals('Ашу'));
      });

      test('должен возвращать исходную строку для неизвестной эмоции', () {
        expect(AppConstants.getEmotionName('unknown', 'ru'), equals('unknown'));
        expect(AppConstants.getEmotionName('unknown', 'kk'), equals('unknown'));
      });

      test('должен поддерживать альтернативные ключи эмоций', () {
        expect(AppConstants.getEmotionName('happy', 'ru'), equals('Радость'));
        expect(AppConstants.getEmotionName('sad', 'ru'), equals('Грусть'));
        expect(AppConstants.getEmotionName('anxious', 'ru'), equals('Тревога'));
        expect(AppConstants.getEmotionName('angry', 'ru'), equals('Гнев'));
      });
    });

    // ==================== getPeriodName ====================
    group('getPeriodName', () {
      test('должен возвращать русское название периода', () {
        expect(AppConstants.getPeriodName('week', 'ru'), equals('Неделя'));
        expect(AppConstants.getPeriodName('month', 'ru'), equals('Месяц'));
        expect(AppConstants.getPeriodName('year', 'ru'), equals('Год'));
      });

      test('должен возвращать казахское название периода', () {
        expect(AppConstants.getPeriodName('week', 'kk'), equals('Апта'));
        expect(AppConstants.getPeriodName('month', 'kk'), equals('Ай'));
        expect(AppConstants.getPeriodName('year', 'kk'), equals('Жыл'));
      });

      test('должен возвращать исходную строку для неизвестного периода', () {
        expect(AppConstants.getPeriodName('century', 'ru'), equals('century'));
        expect(AppConstants.getPeriodName('century', 'kk'), equals('century'));
      });
    });

    // ==================== Периоды статистики ====================
    group('Периоды статистики', () {
      test('должно быть 3 периода', () {
        expect(AppConstants.statisticsPeriods.length, equals(3));
      });

      test('все периоды должны иметь русские названия', () {
        for (final period in AppConstants.statisticsPeriods) {
          expect(
            AppConstants.periodNamesRu.containsKey(period),
            isTrue,
            reason: 'Период "$period" должен иметь русское название',
          );
        }
      });

      test('все периоды должны иметь казахские названия', () {
        for (final period in AppConstants.statisticsPeriods) {
          expect(
            AppConstants.periodNamesKk.containsKey(period),
            isTrue,
            reason: 'Период "$period" должен иметь казахское название',
          );
        }
      });
    });

    // ==================== Таймауты ====================
    group('Таймауты', () {
      test('connectionTimeout должен быть разумным значением', () {
        expect(AppConstants.connectionTimeout.inSeconds, greaterThan(0));
        expect(AppConstants.connectionTimeout.inSeconds, lessThanOrEqualTo(60));
      });

      test('receiveTimeout должен быть разумным значением', () {
        expect(AppConstants.receiveTimeout.inSeconds, greaterThan(0));
        expect(AppConstants.receiveTimeout.inSeconds, lessThanOrEqualTo(60));
      });
    });
  });
}
