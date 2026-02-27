// Provider для управления напоминаниями
import 'package:flutter/material.dart';
import '../../data/models/reminder_model.dart';
import '../../data/services/api_service.dart';
import '../../data/services/storage_service.dart';

class ReminderProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<Reminder> _reminders = [];
  bool _isLoading = false;
  String? _error;

  // Геттеры
  List<Reminder> get reminders => _reminders;
  List<Reminder> get activeReminders => _reminders.where((r) => r.isActive).toList();
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Инициализация токена
  Future<void> init() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _apiService.setToken(token);
    }
  }

  // Загрузка напоминаний
  Future<void> loadReminders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _reminders = await _apiService.getReminders();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Создание нового напоминания
  Future<bool> createReminder(Reminder reminder) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final createdReminder = await _apiService.createReminder(reminder);
      _reminders.add(createdReminder);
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

  // Обновление напоминания
  Future<bool> updateReminder(String id, Reminder reminder) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final updatedReminder = await _apiService.updateReminder(id, reminder);
      final index = _reminders.indexWhere((r) => r.id == id);
      if (index != -1) {
        _reminders[index] = updatedReminder;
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

  // Удаление напоминания
  Future<bool> deleteReminder(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _apiService.deleteReminder(id);
      _reminders.removeWhere((r) => r.id == id);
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

  // Переключение активности напоминания
  Future<bool> toggleReminder(String id) async {
    final reminder = _reminders.firstWhere((r) => r.id == id);
    return await updateReminder(
      id,
      reminder.copyWith(isActive: !reminder.isActive),
    );
  }

  // Очистка ошибок
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
