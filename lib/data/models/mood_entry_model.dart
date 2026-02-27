// Модель записи настроения
class MoodEntry {
  final String id;
  final String userId;
  final String emotion;
  final int intensity;
  final String? note;
  final String? photoUrl;
  final DateTime entryDate;
  final DateTime entryTime;
  final List<String> tags;
  final DateTime? createdAt;

  MoodEntry({
    required this.id,
    required this.userId,
    required this.emotion,
    required this.intensity,
    this.note,
    this.photoUrl,
    required this.entryDate,
    required this.entryTime,
    this.tags = const [],
    this.createdAt,
  });

  // Создание объекта MoodEntry из JSON
  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    // Обработка тегов
    List<String> tagsList = [];
    if (json['tags'] != null) {
      if (json['tags'] is List) {
        tagsList = (json['tags'] as List)
            .map((tagData) {
              if (tagData is Map && tagData['tag'] != null) {
                return tagData['tag']['name'] as String;
              } else if (tagData is String) {
                return tagData;
              }
              return '';
            })
            .where((tag) => tag.isNotEmpty)
            .toList();
      }
    }

    return MoodEntry(
      id: json['id'] as String,
      userId: json['userId'] as String? ?? json['user_id'] as String,
      emotion: json['emotion'] as String,
      intensity: json['intensity'] as int,
      note: json['note'] as String?,
      photoUrl: json['photoUrl'] as String? ?? json['photo_url'] as String?,
      entryDate: DateTime.parse(json['entryDate'] as String? ?? json['entry_date'] as String),
      entryTime: _parseTime(json['entryTime'] as String? ?? json['entry_time'] as String),
      tags: tagsList,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  // Вспомогательная функция для парсинга времени
  static DateTime _parseTime(String timeString) {
    try {
      // Если это полная дата-время
      if (timeString.contains('T') || timeString.contains(' ')) {
        return DateTime.parse(timeString);
      }
      // Если это только время (HH:mm:ss)
      return DateTime.parse('1970-01-01T$timeString');
    } catch (e) {
      return DateTime.now();
    }
  }

  // Преобразование объекта MoodEntry в JSON для отправки на сервер
  Map<String, dynamic> toJson() {
    return {
      'emotion': emotion,
      'intensity': intensity,
      'note': note,
      'photoUrl': photoUrl,
      'entryDate': entryDate.toIso8601String().split('T')[0],
      'entryTime': '${entryTime.hour.toString().padLeft(2, '0')}:'
          '${entryTime.minute.toString().padLeft(2, '0')}:'
          '${entryTime.second.toString().padLeft(2, '0')}',
      'tags': tags,
    };
  }

  // Копирование объекта с изменением некоторых полей
  MoodEntry copyWith({
    String? id,
    String? userId,
    String? emotion,
    int? intensity,
    String? note,
    String? photoUrl,
    DateTime? entryDate,
    DateTime? entryTime,
    List<String>? tags,
    DateTime? createdAt,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      emotion: emotion ?? this.emotion,
      intensity: intensity ?? this.intensity,
      note: note ?? this.note,
      photoUrl: photoUrl ?? this.photoUrl,
      entryDate: entryDate ?? this.entryDate,
      entryTime: entryTime ?? this.entryTime,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Получение времени в формате HH:mm
  String get formattedTime {
    return '${entryTime.hour.toString().padLeft(2, '0')}:'
        '${entryTime.minute.toString().padLeft(2, '0')}';
  }

  // Получение даты в формате dd.MM.yyyy
  String get formattedDate {
    return '${entryDate.day.toString().padLeft(2, '0')}.'
        '${entryDate.month.toString().padLeft(2, '0')}.'
        '${entryDate.year}';
  }
}
