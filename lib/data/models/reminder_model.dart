// Модель напоминания
class Reminder {
  final String id;
  final String userId;
  final DateTime time;
  final bool isActive;
  final String days;

  Reminder({
    required this.id,
    required this.userId,
    required this.time,
    required this.isActive,
    required this.days,
  });

  // Создание объекта Reminder из JSON
  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['id'] as String,
      userId: json['userId'] as String? ?? json['user_id'] as String,
      time: _parseTime(json['time'] as String),
      isActive: json['isActive'] as bool? ?? json['is_active'] as bool? ?? true,
      days: json['days'] as String? ?? 'all',
    );
  }

  // Вспомогательная функция для парсинга времени
  static DateTime _parseTime(String timeString) {
    try {
      if (timeString.contains('T') || timeString.contains(' ')) {
        return DateTime.parse(timeString);
      }
      return DateTime.parse('1970-01-01T$timeString');
    } catch (e) {
      return DateTime.now();
    }
  }

  // Преобразование объекта Reminder в JSON для отправки на сервер
  Map<String, dynamic> toJson() {
    return {
      'time': '${time.hour.toString().padLeft(2, '0')}:'
          '${time.minute.toString().padLeft(2, '0')}:00',
      'days': days,
      'isActive': isActive,
    };
  }

  // Копирование объекта с изменением некоторых полей
  Reminder copyWith({
    String? id,
    String? userId,
    DateTime? time,
    bool? isActive,
    String? days,
  }) {
    return Reminder(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      time: time ?? this.time,
      isActive: isActive ?? this.isActive,
      days: days ?? this.days,
    );
  }

  // Получение времени в формате HH:mm
  String get formattedTime {
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }

  // Проверка, активно ли напоминание в указанный день
  bool isActiveOnDay(int weekday) {
    if (days == 'all') return true;
    
    final daysList = days.split(',');
    final dayNames = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun'];
    
    // weekday в Flutter: 1 (Monday) - 7 (Sunday)
    final dayName = dayNames[weekday - 1];
    return daysList.contains(dayName);
  }
}
