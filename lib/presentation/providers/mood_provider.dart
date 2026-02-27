// Provider для управления записями настроения
import 'package:flutter/material.dart';
import '../../data/models/mood_entry_model.dart';
import '../../data/services/api_service.dart';
import '../../data/services/storage_service.dart';

class MoodProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<MoodEntry> _moodEntries = [];
  bool _isLoading = false;
  String? _error;

  // Геттеры
  List<MoodEntry> get moodEntries => _moodEntries;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Инициализация токена
  Future<void> init() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _apiService.setToken(token);
    }
  }

  // Загрузка записей настроения
  Future<void> loadMoodEntries({
    String? startDate,
    String? endDate,
    String? emotion,
    int? limit,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _moodEntries = await _apiService.getMoodEntries(
        startDate: startDate,
        endDate: endDate,
        emotion: emotion,
        limit: limit,
      );
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Создание новой записи настроения
  Future<bool> createMoodEntry(MoodEntry entry) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final createdEntry = await _apiService.createMoodEntry(entry);
      _moodEntries.insert(0, createdEntry);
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

  // Обновление записи настроения
  Future<bool> updateMoodEntry(String id, MoodEntry entry) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final updatedEntry = await _apiService.updateMoodEntry(id, entry);
      final index = _moodEntries.indexWhere((e) => e.id == id);
      if (index != -1) {
        _moodEntries[index] = updatedEntry;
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

  // Удаление записи настроения
  Future<bool> deleteMoodEntry(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.deleteMoodEntry(id);
      _moodEntries.removeWhere((e) => e.id == id);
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

  // Получение записей за сегодня
  List<MoodEntry> getTodayEntries() {
    final today = DateTime.now();
    return _moodEntries.where((entry) {
      return entry.entryDate.year == today.year &&
          entry.entryDate.month == today.month &&
          entry.entryDate.day == today.day;
    }).toList();
  }

  // Получение последней записи
  MoodEntry? getLatestEntry() {
    if (_moodEntries.isEmpty) return null;
    return _moodEntries.first;
  }

  // Очистка ошибок
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
