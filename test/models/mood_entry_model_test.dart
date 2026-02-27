// Тесты для модели MoodEntry
import 'package:flutter_test/flutter_test.dart';
import 'package:kais/data/models/mood_entry_model.dart';

void main() {
  group('MoodEntry Model Tests', () {
    // ==================== fromJson ====================
    group('fromJson', () {
      test('должен корректно создать MoodEntry из полного JSON', () {
        final json = {
          'id': 'test-id-123',
          'userId': 'user-id-456',
          'emotion': 'joy',
          'intensity': 8,
          'note': 'Отличный день!',
          'photoUrl': 'https://example.com/photo.jpg',
          'entryDate': '2024-01-15',
          'entryTime': '14:30:00',
          'tags': ['работа', 'семья'],
          'createdAt': '2024-01-15T14:30:00.000Z',
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.id, equals('test-id-123'));
        expect(moodEntry.userId, equals('user-id-456'));
        expect(moodEntry.emotion, equals('joy'));
        expect(moodEntry.intensity, equals(8));
        expect(moodEntry.note, equals('Отличный день!'));
        expect(moodEntry.photoUrl, equals('https://example.com/photo.jpg'));
        expect(moodEntry.entryDate.year, equals(2024));
        expect(moodEntry.entryDate.month, equals(1));
        expect(moodEntry.entryDate.day, equals(15));
        expect(moodEntry.tags, equals(['работа', 'семья']));
        expect(moodEntry.createdAt, isNotNull);
      });

      test('должен парсить теги из вложенного формата {tag: {name: ...}}', () {
        final json = {
          'id': 'test-id',
          'userId': 'user-id',
          'emotion': 'sadness',
          'intensity': 5,
          'entryDate': '2024-02-01',
          'entryTime': '10:00:00',
          'tags': [
            {
              'tag': {'name': 'работа'}
            },
            {
              'tag': {'name': 'стресс'}
            },
          ],
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.tags, equals(['работа', 'стресс']));
      });

      test('должен обрабатывать пустые теги', () {
        final json = {
          'id': 'test-id',
          'userId': 'user-id',
          'emotion': 'calm',
          'intensity': 7,
          'entryDate': '2024-03-01',
          'entryTime': '12:00:00',
          'tags': null,
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.tags, isEmpty);
      });

      test('должен обрабатывать альтернативные ключи JSON (user_id, entry_date)', () {
        final json = {
          'id': 'test-id',
          'user_id': 'user-id-alt',
          'emotion': 'anxiety',
          'intensity': 6,
          'entry_date': '2024-04-15',
          'entry_time': '09:30:00',
          'tags': [],
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.userId, equals('user-id-alt'));
        expect(moodEntry.entryDate.month, equals(4));
      });

      test('должен парсить полное время (ISO 8601)', () {
        final json = {
          'id': 'test-id',
          'userId': 'user-id',
          'emotion': 'joy',
          'intensity': 9,
          'entryDate': '2024-05-20',
          'entryTime': '2024-05-20T15:45:00.000Z',
          'tags': [],
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.entryTime, isNotNull);
      });

      test('должен обрабатывать отсутствие createdAt', () {
        final json = {
          'id': 'test-id',
          'userId': 'user-id',
          'emotion': 'anger',
          'intensity': 4,
          'entryDate': '2024-06-10',
          'entryTime': '18:00:00',
          'tags': [],
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.createdAt, isNull);
      });

      test('должен обрабатывать отсутствие note и photoUrl', () {
        final json = {
          'id': 'test-id',
          'userId': 'user-id',
          'emotion': 'calm',
          'intensity': 7,
          'entryDate': '2024-07-01',
          'entryTime': '08:00:00',
          'tags': [],
        };

        final moodEntry = MoodEntry.fromJson(json);

        expect(moodEntry.note, isNull);
        expect(moodEntry.photoUrl, isNull);
      });
    });

    // ==================== toJson ====================
    group('toJson', () {
      test('должен корректно преобразовать MoodEntry в JSON', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'joy',
          intensity: 8,
          note: 'Отличный день!',
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 14, 30, 0),
          tags: ['работа', 'семья'],
        );

        final json = moodEntry.toJson();

        expect(json['emotion'], equals('joy'));
        expect(json['intensity'], equals(8));
        expect(json['note'], equals('Отличный день!'));
        expect(json['entryDate'], equals('2024-01-15'));
        expect(json['entryTime'], equals('14:30:00'));
        expect(json['tags'], equals(['работа', 'семья']));
      });

      test('toJson не должен содержать id и userId', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'sadness',
          intensity: 3,
          entryDate: DateTime(2024, 2, 1),
          entryTime: DateTime(1970, 1, 1, 10, 0, 0),
        );

        final json = moodEntry.toJson();

        expect(json.containsKey('id'), isFalse);
        expect(json.containsKey('userId'), isFalse);
      });
    });

    // ==================== copyWith ====================
    group('copyWith', () {
      test('должен создать копию с изменённым emotion', () {
        final original = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'joy',
          intensity: 8,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 14, 30, 0),
        );

        final copy = original.copyWith(emotion: 'sadness');

        expect(copy.emotion, equals('sadness'));
        expect(copy.id, equals(original.id));
        expect(copy.intensity, equals(original.intensity));
      });

      test('должен создать копию с изменённой intensity', () {
        final original = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'joy',
          intensity: 5,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 14, 30, 0),
        );

        final copy = original.copyWith(intensity: 10);

        expect(copy.intensity, equals(10));
        expect(copy.emotion, equals(original.emotion));
      });

      test('должен создать точную копию без аргументов', () {
        final original = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'calm',
          intensity: 7,
          note: 'Тестовая заметка',
          entryDate: DateTime(2024, 3, 20),
          entryTime: DateTime(1970, 1, 1, 12, 0, 0),
          tags: ['тег1', 'тег2'],
        );

        final copy = original.copyWith();

        expect(copy.id, equals(original.id));
        expect(copy.userId, equals(original.userId));
        expect(copy.emotion, equals(original.emotion));
        expect(copy.intensity, equals(original.intensity));
        expect(copy.note, equals(original.note));
        expect(copy.tags, equals(original.tags));
      });
    });

    // ==================== formattedTime ====================
    group('formattedTime', () {
      test('должен возвращать время в формате HH:mm', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'joy',
          intensity: 8,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 14, 30, 0),
        );

        expect(moodEntry.formattedTime, equals('14:30'));
      });

      test('должен добавлять ведущий ноль для часа < 10', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'calm',
          intensity: 5,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 8, 5, 0),
        );

        expect(moodEntry.formattedTime, equals('08:05'));
      });

      test('должен корректно отображать полночь', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'calm',
          intensity: 5,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 0, 0, 0),
        );

        expect(moodEntry.formattedTime, equals('00:00'));
      });
    });

    // ==================== formattedDate ====================
    group('formattedDate', () {
      test('должен возвращать дату в формате dd.MM.yyyy', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'joy',
          intensity: 8,
          entryDate: DateTime(2024, 1, 15),
          entryTime: DateTime(1970, 1, 1, 14, 30, 0),
        );

        expect(moodEntry.formattedDate, equals('15.01.2024'));
      });

      test('должен добавлять ведущий ноль для дня и месяца < 10', () {
        final moodEntry = MoodEntry(
          id: 'test-id',
          userId: 'user-id',
          emotion: 'sadness',
          intensity: 3,
          entryDate: DateTime(2024, 3, 5),
          entryTime: DateTime(1970, 1, 1, 10, 0, 0),
        );

        expect(moodEntry.formattedDate, equals('05.03.2024'));
      });
    });
  });
}
