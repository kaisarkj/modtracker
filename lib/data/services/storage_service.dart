// Сервис для работы с локальным хранилищем
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../config/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  late SharedPreferences _prefs;
  final _secureStorage = const FlutterSecureStorage();

  // Инициализация хранилища
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ==================== ТОКЕН АВТОРИЗАЦИИ (Безопасное хранилище) ====================

  // Сохранение токена
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConstants.tokenKey, value: token);
  }

  // Получение токена
  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.tokenKey);
  }

  // Удаление токена
  Future<void> deleteToken() async {
    await _secureStorage.delete(key: AppConstants.tokenKey);
  }

  // ==================== ID ПОЛЬЗОВАТЕЛЯ ====================

  // Сохранение ID пользователя
  Future<void> saveUserId(String userId) async {
    await _prefs.setString(AppConstants.userIdKey, userId);
  }

  // Получение ID пользователя
  String? getUserId() {
    return _prefs.getString(AppConstants.userIdKey);
  }

  // Удаление ID пользователя
  Future<void> deleteUserId() async {
    await _prefs.remove(AppConstants.userIdKey);
  }

  // ==================== ЯЗЫК ПРИЛОЖЕНИЯ ====================

  // Сохранение языка
  Future<void> saveLanguage(String language) async {
    await _prefs.setString(AppConstants.languageKey, language);
  }

  // Получение языка
  String getLanguage() {
    return _prefs.getString(AppConstants.languageKey) ?? 'ru';
  }

  // ==================== ОЧИСТКА ВСЕХ ДАННЫХ ====================

  // Полная очистка данных (при выходе из аккаунта)
  Future<void> clearAll() async {
    await deleteToken();
    await deleteUserId();
    // Язык сохраняем
  }

  // ==================== КЭШИРОВАНИЕ ====================

  // Сохранение произвольных строковых данных
  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  // Получение строковых данных
  String? getString(String key) {
    return _prefs.getString(key);
  }

  // Сохранение булевых значений
  Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  // Получение булевых значений
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  // Сохранение числовых значений
  Future<void> saveInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  // Получение числовых значений
  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  // Удаление конкретного ключа
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }
}
