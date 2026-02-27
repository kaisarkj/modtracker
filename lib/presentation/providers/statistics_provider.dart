// Provider для управления статистикой и аналитикой
import 'package:flutter/material.dart';
import '../../data/services/api_service.dart';
import '../../data/services/storage_service.dart';

class StatisticsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  Map<String, dynamic>? _statistics;
  List<Map<String, dynamic>> _topTags = [];
  Map<String, dynamic>? _patterns;
  bool _isLoading = false;
  String? _error;

  // Геттеры
  Map<String, dynamic>? get statistics => _statistics;
  List<Map<String, dynamic>> get topTags => _topTags;
  Map<String, dynamic>? get patterns => _patterns;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Инициализация токена
  Future<void> init() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _apiService.setToken(token);
    }
  }

  // Загрузка статистики
  Future<void> loadStatistics({
    String? startDate,
    String? endDate,
    String? period,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _statistics = await _apiService.getStatistics(
        startDate: startDate,
        endDate: endDate,
        period: period,
      );
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Загрузка топ тегов
  Future<void> loadTopTags({int? limit}) async {
    try {
      _topTags = await _apiService.getTopTags(limit: limit);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Загрузка паттернов
  Future<void> loadPatterns({int? days}) async {
    try {
      _patterns = await _apiService.getPatterns(days: days);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Очистка данных
  void clear() {
    _statistics = null;
    _topTags = [];
    _patterns = null;
    _error = null;
    notifyListeners();
  }

  // Очистка ошибок
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
