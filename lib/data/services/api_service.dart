// Базовый сервис для работы с API
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/constants.dart';
import '../models/user_model.dart';
import '../models/mood_entry_model.dart';
import '../models/reminder_model.dart';

class ApiService {
  final String baseUrl;
  String? _token;

  ApiService({this.baseUrl = AppConstants.baseUrl});

  // Установка токена авторизации
  void setToken(String? token) {
    _token = token;
  }

  // Получение заголовков с токеном
  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Обработка ошибок API
  void _handleError(http.Response response) {
    if (response.statusCode >= 400) {
      final errorBody = json.decode(response.body);
      throw ApiException(
        statusCode: response.statusCode,
        message: errorBody['error'] ?? errorBody['message'] ?? 'Неизвестная ошибка',
      );
    }
  }

  // ==================== АУТЕНТИФИКАЦИЯ ====================

  // Регистрация нового пользователя
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    String? name,
    String? language,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/register'),
      headers: _headers,
      body: json.encode({
        'email': email,
        'password': password,
        'name': name,
        'language': language ?? 'ru',
      }),
    );

    _handleError(response);
    return json.decode(response.body);
  }

  // Авторизация пользователя
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/login'),
      headers: _headers,
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    _handleError(response);
    return json.decode(response.body);
  }

  // Получение профиля пользователя
  Future<User> getProfile() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/profile'),
      headers: _headers,
    );

    _handleError(response);
    final data = json.decode(response.body);
    return User.fromJson(data['user']);
  }

  // Обновление профиля пользователя
  Future<User> updateProfile({String? name, String? language}) async {
    final response = await http.put(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/profile'),
      headers: _headers,
      body: json.encode({
        if (name != null) 'name': name,
        if (language != null) 'language': language,
      }),
    );

    _handleError(response);
    final data = json.decode(response.body);
    return User.fromJson(data['user']);
  }

  // Смена пароля пользователя
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/change-password'),
      headers: _headers,
      body: json.encode({
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      }),
    );

    _handleError(response);
  }

  // Запрос на восстановление пароля
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/forgot-password'),
      headers: _headers,
      body: json.encode({'email': email}),
    );

    _handleError(response);
    return json.decode(response.body);
  }

  // Сброс пароля с использованием токена
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.authEndpoint}/reset-password'),
      headers: _headers,
      body: json.encode({
        'token': token,
        'newPassword': newPassword,
      }),
    );

    _handleError(response);
  }

  // ==================== ЗАПИСИ НАСТРОЕНИЯ ====================

  // Создание новой записи настроения
  Future<MoodEntry> createMoodEntry(MoodEntry entry) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.moodsEndpoint}'),
      headers: _headers,
      body: json.encode(entry.toJson()),
    );

    _handleError(response);
    final data = json.decode(response.body);
    return MoodEntry.fromJson(data['moodEntry']);
  }

  // Получение списка записей настроения
  Future<List<MoodEntry>> getMoodEntries({
    String? startDate,
    String? endDate,
    String? emotion,
    int? limit,
    int? offset,
  }) async {
    final queryParams = <String, String>{};
    if (startDate != null) queryParams['startDate'] = startDate;
    if (endDate != null) queryParams['endDate'] = endDate;
    if (emotion != null) queryParams['emotion'] = emotion;
    if (limit != null) queryParams['limit'] = limit.toString();
    if (offset != null) queryParams['offset'] = offset.toString();

    final uri = Uri.parse('$baseUrl${AppConstants.moodsEndpoint}')
        .replace(queryParameters: queryParams);

    final response = await http.get(uri, headers: _headers);

    _handleError(response);
    final data = json.decode(response.body);
    return (data['moodEntries'] as List)
        .map((json) => MoodEntry.fromJson(json))
        .toList();
  }

  // Получение одной записи настроения
  Future<MoodEntry> getMoodEntryById(String id) async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConstants.moodsEndpoint}/$id'),
      headers: _headers,
    );

    _handleError(response);
    final data = json.decode(response.body);
    return MoodEntry.fromJson(data['moodEntry']);
  }

  // Обновление записи настроения
  Future<MoodEntry> updateMoodEntry(String id, MoodEntry entry) async {
    final response = await http.put(
      Uri.parse('$baseUrl${AppConstants.moodsEndpoint}/$id'),
      headers: _headers,
      body: json.encode(entry.toJson()),
    );

    _handleError(response);
    final data = json.decode(response.body);
    return MoodEntry.fromJson(data['moodEntry']);
  }

  // Удаление записи настроения
  Future<void> deleteMoodEntry(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl${AppConstants.moodsEndpoint}/$id'),
      headers: _headers,
    );

    _handleError(response);
  }

  // ==================== СТАТИСТИКА ====================

  // Получение статистики
  Future<Map<String, dynamic>> getStatistics({
    String? startDate,
    String? endDate,
    String? period,
  }) async {
    final queryParams = <String, String>{};
    if (startDate != null) queryParams['startDate'] = startDate;
    if (endDate != null) queryParams['endDate'] = endDate;
    if (period != null) queryParams['period'] = period;

    final uri = Uri.parse('$baseUrl${AppConstants.statisticsEndpoint}')
        .replace(queryParameters: queryParams);

    final response = await http.get(uri, headers: _headers);

    _handleError(response);
    return json.decode(response.body);
  }

  // Получение топ тегов
  Future<List<Map<String, dynamic>>> getTopTags({int? limit}) async {
    final queryParams = <String, String>{};
    if (limit != null) queryParams['limit'] = limit.toString();

    final uri = Uri.parse('$baseUrl${AppConstants.statisticsEndpoint}/tags')
        .replace(queryParameters: queryParams);

    final response = await http.get(uri, headers: _headers);

    _handleError(response);
    final data = json.decode(response.body);
    return List<Map<String, dynamic>>.from(data['tags']);
  }

  // Получение паттернов
  Future<Map<String, dynamic>> getPatterns({int? days}) async {
    final queryParams = <String, String>{};
    if (days != null) queryParams['days'] = days.toString();

    final uri = Uri.parse('$baseUrl${AppConstants.statisticsEndpoint}/patterns')
        .replace(queryParameters: queryParams);

    final response = await http.get(uri, headers: _headers);

    _handleError(response);
    return json.decode(response.body);
  }

  // ==================== НАПОМИНАНИЯ ====================

  // Создание напоминания
  Future<Reminder> createReminder(Reminder reminder) async {
    final response = await http.post(
      Uri.parse('$baseUrl${AppConstants.remindersEndpoint}'),
      headers: _headers,
      body: json.encode(reminder.toJson()),
    );

    _handleError(response);
    final data = json.decode(response.body);
    return Reminder.fromJson(data['reminder']);
  }

  // Получение списка напоминаний
  Future<List<Reminder>> getReminders() async {
    final response = await http.get(
      Uri.parse('$baseUrl${AppConstants.remindersEndpoint}'),
      headers: _headers,
    );

    _handleError(response);
    final data = json.decode(response.body);
    return (data['reminders'] as List)
        .map((json) => Reminder.fromJson(json))
        .toList();
  }

  // Обновление напоминания
  Future<Reminder> updateReminder(String id, Reminder reminder) async {
    final response = await http.put(
      Uri.parse('$baseUrl${AppConstants.remindersEndpoint}/$id'),
      headers: _headers,
      body: json.encode(reminder.toJson()),
    );

    _handleError(response);
    final data = json.decode(response.body);
    return Reminder.fromJson(data['reminder']);
  }

  // Удаление напоминания
  Future<void> deleteReminder(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl${AppConstants.remindersEndpoint}/$id'),
      headers: _headers,
    );

    _handleError(response);
  }
}

// Класс для обработки исключений API
class ApiException implements Exception {
  final int statusCode;
  final String message;

  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
