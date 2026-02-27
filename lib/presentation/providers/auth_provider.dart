// Provider для управления аутентификацией
import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/services/api_service.dart';
import '../../data/services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  User? _user;
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _error;

  // Геттеры
  User? get user => _user;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Инициализация (проверка сохраненного токена)
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _storageService.getToken();
      if (token != null && token.isNotEmpty) {
        _apiService.setToken(token);
        _user = await _apiService.getProfile();
        _isAuthenticated = true;
      }
    } catch (e) {
      // Если токен невалидный, удаляем его
      await _storageService.clearAll();
      _isAuthenticated = false;
    }

    _isLoading = false;
    notifyListeners();
  }

  // Регистрация нового пользователя
  Future<bool> register({
    required String email,
    required String password,
    String? name,
    String? language,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.register(
        email: email,
        password: password,
        name: name,
        language: language,
      );

      final token = response['token'] as String;
      _user = User.fromJson(response['user']);

      // Сохраняем токен и ID пользователя
      await _storageService.saveToken(token);
      await _storageService.saveUserId(_user!.id);
      _apiService.setToken(token);

      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Авторизация пользователя
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      final token = response['token'] as String;
      _user = User.fromJson(response['user']);

      // Сохраняем токен и ID пользователя
      await _storageService.saveToken(token);
      await _storageService.saveUserId(_user!.id);
      _apiService.setToken(token);

      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Выход из аккаунта
  Future<void> logout() async {
    await _storageService.clearAll();
    _apiService.setToken(null);
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  // Обновление профиля
  Future<bool> updateProfile({String? name, String? language}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _user = await _apiService.updateProfile(
        name: name,
        language: language,
      );

      // Сохраняем новый язык
      if (language != null) {
        await _storageService.saveLanguage(language);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Смена пароля
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Запрос на восстановление пароля
  Future<Map<String, dynamic>?> forgotPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.forgotPassword(email);
      _isLoading = false;
      notifyListeners();
      return response;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Сброс пароля
  Future<bool> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.resetPassword(
        token: token,
        newPassword: newPassword,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Очистка ошибок
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
