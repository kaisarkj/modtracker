// Тесты для ApiService
import 'package:flutter_test/flutter_test.dart';
import 'package:kais/data/services/api_service.dart';

void main() {
  group('ApiService Tests', () {
    late ApiService apiService;

    setUp(() {
      apiService = ApiService(baseUrl: 'http://test-server:3000/api');
    });

    // ==================== Конструктор ====================
    group('Конструктор', () {
      test('должен создать ApiService с baseUrl по умолчанию', () {
        final service = ApiService();
        expect(service, isNotNull);
      });

      test('должен создать ApiService с кастомным baseUrl', () {
        final service = ApiService(baseUrl: 'http://custom:4000/api');
        expect(service, isNotNull);
      });
    });

    // ==================== Токен авторизации ====================
    group('Токен авторизации', () {
      test('должен устанавливать токен', () {
        // Не должно вызывать исключение
        expect(() => apiService.setToken('test-token'), returnsNormally);
      });

      test('должен устанавливать null-токен', () {
        expect(() => apiService.setToken(null), returnsNormally);
      });

      test('должен переустанавливать токен', () {
        apiService.setToken('token-1');
        expect(() => apiService.setToken('token-2'), returnsNormally);
      });
    });
  });

  // ==================== ApiException ====================
  group('ApiException Tests', () {
    test('должен создать ApiException с корректными параметрами', () {
      final exception = ApiException(
        statusCode: 401,
        message: 'Не авторизован',
      );

      expect(exception.statusCode, equals(401));
      expect(exception.message, equals('Не авторизован'));
    });

    test('toString должен содержать сообщение и код статуса', () {
      final exception = ApiException(
        statusCode: 404,
        message: 'Не найдено',
      );

      final str = exception.toString();

      expect(str, contains('404'));
      expect(str, contains('Не найдено'));
      expect(str, contains('ApiException'));
    });

    test('должен быть экземпляром Exception', () {
      final exception = ApiException(
        statusCode: 500,
        message: 'Ошибка сервера',
      );

      expect(exception, isA<Exception>());
    });

    test('должен содержать различные коды статуса', () {
      final exceptions = [
        ApiException(statusCode: 400, message: 'Bad Request'),
        ApiException(statusCode: 401, message: 'Unauthorized'),
        ApiException(statusCode: 403, message: 'Forbidden'),
        ApiException(statusCode: 404, message: 'Not Found'),
        ApiException(statusCode: 500, message: 'Internal Server Error'),
      ];

      expect(exceptions[0].statusCode, equals(400));
      expect(exceptions[1].statusCode, equals(401));
      expect(exceptions[2].statusCode, equals(403));
      expect(exceptions[3].statusCode, equals(404));
      expect(exceptions[4].statusCode, equals(500));
    });
  });
}
