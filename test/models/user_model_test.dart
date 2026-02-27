// Тесты для модели User
import 'package:flutter_test/flutter_test.dart';
import 'package:kais/data/models/user_model.dart';

void main() {
  group('User Model Tests', () {
    // ==================== fromJson ====================
    group('fromJson', () {
      test('должен корректно создать User из полного JSON', () {
        final json = {
          'id': 'user-id-123',
          'email': 'test@example.com',
          'name': 'Тестовый Пользователь',
          'language': 'ru',
          'createdAt': '2024-01-15T10:30:00.000Z',
        };

        final user = User.fromJson(json);

        expect(user.id, equals('user-id-123'));
        expect(user.email, equals('test@example.com'));
        expect(user.name, equals('Тестовый Пользователь'));
        expect(user.language, equals('ru'));
        expect(user.createdAt, isNotNull);
        expect(user.createdAt!.year, equals(2024));
      });

      test('должен использовать язык "ru" по умолчанию', () {
        final json = {
          'id': 'user-id',
          'email': 'test@example.com',
        };

        final user = User.fromJson(json);

        expect(user.language, equals('ru'));
      });

      test('должен обрабатывать отсутствие name', () {
        final json = {
          'id': 'user-id',
          'email': 'test@example.com',
          'language': 'kk',
        };

        final user = User.fromJson(json);

        expect(user.name, isNull);
        expect(user.language, equals('kk'));
      });

      test('должен обрабатывать отсутствие createdAt', () {
        final json = {
          'id': 'user-id',
          'email': 'test@example.com',
        };

        final user = User.fromJson(json);

        expect(user.createdAt, isNull);
      });

      test('должен корректно парсить казахский язык', () {
        final json = {
          'id': 'user-id',
          'email': 'user@mail.kz',
          'name': 'Қасым',
          'language': 'kk',
        };

        final user = User.fromJson(json);

        expect(user.language, equals('kk'));
        expect(user.name, equals('Қасым'));
      });
    });

    // ==================== toJson ====================
    group('toJson', () {
      test('должен корректно преобразовать User в JSON', () {
        final createdAt = DateTime(2024, 1, 15, 10, 30, 0);
        final user = User(
          id: 'user-id-123',
          email: 'test@example.com',
          name: 'Тестовый Пользователь',
          language: 'ru',
          createdAt: createdAt,
        );

        final json = user.toJson();

        expect(json['id'], equals('user-id-123'));
        expect(json['email'], equals('test@example.com'));
        expect(json['name'], equals('Тестовый Пользователь'));
        expect(json['language'], equals('ru'));
        expect(json['createdAt'], isNotNull);
      });

      test('должен сохранять null для отсутствующих полей', () {
        final user = User(
          id: 'user-id',
          email: 'test@example.com',
          language: 'ru',
        );

        final json = user.toJson();

        expect(json['name'], isNull);
        expect(json['createdAt'], isNull);
      });
    });

    // ==================== copyWith ====================
    group('copyWith', () {
      test('должен создать копию с изменённым именем', () {
        final original = User(
          id: 'user-id',
          email: 'test@example.com',
          name: 'Старое имя',
          language: 'ru',
        );

        final copy = original.copyWith(name: 'Новое имя');

        expect(copy.name, equals('Новое имя'));
        expect(copy.id, equals(original.id));
        expect(copy.email, equals(original.email));
        expect(copy.language, equals(original.language));
      });

      test('должен создать копию с изменённым языком', () {
        final original = User(
          id: 'user-id',
          email: 'test@example.com',
          language: 'ru',
        );

        final copy = original.copyWith(language: 'kk');

        expect(copy.language, equals('kk'));
        expect(copy.email, equals(original.email));
      });

      test('должен создать точную копию без аргументов', () {
        final original = User(
          id: 'user-id',
          email: 'test@example.com',
          name: 'Тест',
          language: 'ru',
        );

        final copy = original.copyWith();

        expect(copy.id, equals(original.id));
        expect(copy.email, equals(original.email));
        expect(copy.name, equals(original.name));
        expect(copy.language, equals(original.language));
      });
    });

    // ==================== Roundtrip: fromJson -> toJson ====================
    group('JSON roundtrip', () {
      test('должен сохранять данные при преобразовании JSON -> Model -> JSON', () {
        final originalJson = {
          'id': 'roundtrip-id',
          'email': 'roundtrip@example.com',
          'name': 'Roundtrip Test',
          'language': 'ru',
          'createdAt': '2024-06-15T12:00:00.000Z',
        };

        final user = User.fromJson(originalJson);
        final resultJson = user.toJson();

        expect(resultJson['id'], equals(originalJson['id']));
        expect(resultJson['email'], equals(originalJson['email']));
        expect(resultJson['name'], equals(originalJson['name']));
        expect(resultJson['language'], equals(originalJson['language']));
      });
    });
  });
}
