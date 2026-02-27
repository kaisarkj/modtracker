// Тесты для модели Reminder
import 'package:flutter_test/flutter_test.dart';
import 'package:kais/data/models/reminder_model.dart';

void main() {
  group('Reminder Model Tests', () {
    // ==================== fromJson ====================
    group('fromJson', () {
      test('должен корректно создать Reminder из полного JSON', () {
        final json = {
          'id': 'reminder-id-123',
          'userId': 'user-id-456',
          'time': '09:00:00',
          'isActive': true,
          'days': 'mon,wed,fri',
        };

        final reminder = Reminder.fromJson(json);

        expect(reminder.id, equals('reminder-id-123'));
        expect(reminder.userId, equals('user-id-456'));
        expect(reminder.time.hour, equals(9));
        expect(reminder.time.minute, equals(0));
        expect(reminder.isActive, isTrue);
        expect(reminder.days, equals('mon,wed,fri'));
      });

      test('должен использовать альтернативные ключи JSON', () {
        final json = {
          'id': 'reminder-id',
          'user_id': 'user-id-alt',
          'time': '18:30:00',
          'is_active': false,
          'days': 'all',
        };

        final reminder = Reminder.fromJson(json);

        expect(reminder.userId, equals('user-id-alt'));
        expect(reminder.isActive, isFalse);
      });

      test('должен использовать значения по умолчанию', () {
        final json = {
          'id': 'reminder-id',
          'userId': 'user-id',
          'time': '12:00:00',
        };

        final reminder = Reminder.fromJson(json);

        expect(reminder.isActive, isTrue);
        expect(reminder.days, equals('all'));
      });

      test('должен парсить время из ISO 8601 формата', () {
        final json = {
          'id': 'reminder-id',
          'userId': 'user-id',
          'time': '2024-01-15T20:00:00.000Z',
          'isActive': true,
          'days': 'all',
        };

        final reminder = Reminder.fromJson(json);

        expect(reminder.time, isNotNull);
        expect(reminder.time.hour, equals(20));
      });
    });

    // ==================== toJson ====================
    group('toJson', () {
      test('должен корректно преобразовать Reminder в JSON', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 30, 0),
          isActive: true,
          days: 'mon,tue',
        );

        final json = reminder.toJson();

        expect(json['time'], equals('09:30:00'));
        expect(json['days'], equals('mon,tue'));
        expect(json['isActive'], isTrue);
      });

      test('toJson не должен содержать id и userId', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 12, 0, 0),
          isActive: true,
          days: 'all',
        );

        final json = reminder.toJson();

        expect(json.containsKey('id'), isFalse);
        expect(json.containsKey('userId'), isFalse);
      });
    });

    // ==================== copyWith ====================
    group('copyWith', () {
      test('должен создать копию с изменённым isActive', () {
        final original = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 0, 0),
          isActive: true,
          days: 'all',
        );

        final copy = original.copyWith(isActive: false);

        expect(copy.isActive, isFalse);
        expect(copy.id, equals(original.id));
        expect(copy.days, equals(original.days));
      });

      test('должен создать копию с изменёнными днями', () {
        final original = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 0, 0),
          isActive: true,
          days: 'all',
        );

        final copy = original.copyWith(days: 'mon,wed');

        expect(copy.days, equals('mon,wed'));
        expect(copy.isActive, equals(original.isActive));
      });
    });

    // ==================== formattedTime ====================
    group('formattedTime', () {
      test('должен возвращать время в формате HH:mm', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 30, 0),
          isActive: true,
          days: 'all',
        );

        expect(reminder.formattedTime, equals('09:30'));
      });

      test('должен добавлять ведущий ноль', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 7, 5, 0),
          isActive: true,
          days: 'all',
        );

        expect(reminder.formattedTime, equals('07:05'));
      });
    });

    // ==================== isActiveOnDay ====================
    group('isActiveOnDay', () {
      test('должен возвращать true для "all" в любой день', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 0, 0),
          isActive: true,
          days: 'all',
        );

        // Проверяем все дни недели (1=Понедельник, 7=Воскресенье)
        for (int day = 1; day <= 7; day++) {
          expect(reminder.isActiveOnDay(day), isTrue,
              reason: 'Должно быть активно в день $day');
        }
      });

      test('должен возвращать true только для указанных дней', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 0, 0),
          isActive: true,
          days: 'mon,wed,fri',
        );

        expect(reminder.isActiveOnDay(1), isTrue);  // Понедельник
        expect(reminder.isActiveOnDay(2), isFalse); // Вторник
        expect(reminder.isActiveOnDay(3), isTrue);  // Среда
        expect(reminder.isActiveOnDay(4), isFalse); // Четверг
        expect(reminder.isActiveOnDay(5), isTrue);  // Пятница
        expect(reminder.isActiveOnDay(6), isFalse); // Суббота
        expect(reminder.isActiveOnDay(7), isFalse); // Воскресенье
      });

      test('должен возвращать true для выходных дней', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 10, 0, 0),
          isActive: true,
          days: 'sat,sun',
        );

        expect(reminder.isActiveOnDay(1), isFalse); // Понедельник
        expect(reminder.isActiveOnDay(6), isTrue);   // Суббота
        expect(reminder.isActiveOnDay(7), isTrue);   // Воскресенье
      });

      test('должен работать для одного дня', () {
        final reminder = Reminder(
          id: 'reminder-id',
          userId: 'user-id',
          time: DateTime(1970, 1, 1, 9, 0, 0),
          isActive: true,
          days: 'tue',
        );

        expect(reminder.isActiveOnDay(2), isTrue);  // Вторник
        expect(reminder.isActiveOnDay(1), isFalse); // Понедельник
        expect(reminder.isActiveOnDay(3), isFalse); // Среда
      });
    });
  });
}
