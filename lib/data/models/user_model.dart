// Модель пользователя
class User {
  final String id;
  final String email;
  final String? name;
  final String language;
  final DateTime? createdAt;

  User({
    required this.id,
    required this.email,
    this.name,
    required this.language,
    this.createdAt,
  });

  // Создание объекта User из JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String?,
      language: json['language'] as String? ?? 'ru',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
    );
  }

  // Преобразование объекта User в JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'language': language,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  // Копирование объекта с изменением некоторых полей
  User copyWith({
    String? id,
    String? email,
    String? name,
    String? language,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
