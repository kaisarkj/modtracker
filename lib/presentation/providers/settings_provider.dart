// Provider для управления настройками приложения (язык и тема)
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/services/storage_service.dart';

class SettingsProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();

  // Текущий язык
  Locale _locale = const Locale('ru');
  
  // Текущая тема
  ThemeMode _themeMode = ThemeMode.system;
  
  // Ключи для SharedPreferences
  static const String _themeModeKey = 'theme_mode';
  
  // Геттеры
  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  String get languageCode => _locale.languageCode;
  
  // Конструктор
  SettingsProvider() {
    _loadSettings();
  }
  
  // Загрузить сохраненные настройки
  Future<void> _loadSettings() async {
    try {
      await _storageService.init();
      
      // Загрузить язык из StorageService
      final savedLanguage = _storageService.getLanguage();
      _locale = Locale(savedLanguage);
      
      // Загрузить тему из SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final savedThemeIndex = prefs.getInt(_themeModeKey) ?? 0;
      _themeMode = ThemeMode.values[savedThemeIndex];
      
      notifyListeners();
    } catch (e) {
      debugPrint('Ошибка загрузки настроек: $e');
    }
  }
  
  // Изменить язык
  Future<void> changeLanguage(String languageCode) async {
    if (_locale.languageCode == languageCode) return;
    
    _locale = Locale(languageCode);
    await _storageService.saveLanguage(languageCode);
    notifyListeners();
  }
  
  // Изменить тему
  Future<void> changeTheme(ThemeMode mode) async {
    if (_themeMode == mode) return;
    
    _themeMode = mode;
    
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeModeKey, mode.index);
    } catch (e) {
      debugPrint('Ошибка сохранения темы: $e');
    }
    
    notifyListeners();
  }
  
  // Переключить между русским и казахским языком
  Future<void> toggleLanguage() async {
    final newLanguage = _locale.languageCode == 'ru' ? 'kk' : 'ru';
    await changeLanguage(newLanguage);
  }
  
  // Переключить между светлой и темной темой
  Future<void> toggleTheme() async {
    final newMode = _themeMode == ThemeMode.light 
        ? ThemeMode.dark 
        : ThemeMode.light;
    await changeTheme(newMode);
  }
}
