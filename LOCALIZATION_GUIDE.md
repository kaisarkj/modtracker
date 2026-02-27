# 🌍 Руководство по Локализации и Темам

## ✅ ЧТО БЫЛО СДЕЛАНО

### 1. **Настроена локализация (Русский ↔ Казахский)**

#### Созданные файлы:
- ✅ `l10n.yaml` - конфигурация для генерации локализации
- ✅ `lib/l10n/app_ru.arb` - все тексты на русском языке
- ✅ `lib/l10n/app_kk.arb` - все тексты на казахском языке
- ✅ `lib/presentation/providers/settings_provider.dart` - провайдер для управления языком и темой

#### Обновленные файлы:
- ✅ `pubspec.yaml` - добавлена настройка `generate: true`
- ✅ `lib/app.dart` - интегрирован `AppLocalizations.delegate`
- ✅ `lib/config/routes.dart` - добавлен маршрут `/settings`

#### Примеры обновленных экранов с локализацией:
- ✅ `lib/presentation/screens/auth/login_screen.dart` - все тексты локализованы
- ✅ `lib/presentation/screens/profile/profile_screen.dart` - добавлена кнопка настроек

---

### 2. **Добавлена смена темы (Светлая ↔ Темная ↔ Системная)**

#### Созданные файлы:
- ✅ `lib/presentation/screens/settings/settings_screen.dart` - экран настроек с переключателями

#### Доступные темы:
- 🌞 **Светлая тема** - белый фон, темный текст
- 🌙 **Темная тема** - темный фон, светлый текст
- ⚙️ **Системная тема** - следует за настройками системы

---

## 🚀 КАК ИСПОЛЬЗОВАТЬ

### Переход в настройки:
1. Откройте приложение
2. Перейдите в **Профиль** (иконка профиля в AppBar)
3. Нажмите на **Настройки** (Settings)
4. Выберите язык и тему

### Смена языка программно:
```dart
// Получить провайдер
final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);

// Сменить на русский
await settingsProvider.changeLanguage('ru');

// Сменить на казахский
await settingsProvider.changeLanguage('kk');

// Переключить между языками
await settingsProvider.toggleLanguage();
```

### Смена темы программно:
```dart
// Получить провайдер
final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);

// Светлая тема
await settingsProvider.changeTheme(ThemeMode.light);

// Темная тема
await settingsProvider.changeTheme(ThemeMode.dark);

// Системная тема
await settingsProvider.changeTheme(ThemeMode.system);

// Переключить между светлой и темной
await settingsProvider.toggleTheme();
```

---

## 📝 КАК ИСПОЛЬЗОВАТЬ ЛОКАЛИЗАЦИЮ В ВИДЖЕТАХ

### ШАГ 1: Импортировать AppLocalizations
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

### ШАГ 2: Получить объект локализации
```dart
@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  
  return Text(l10n.login); // Вместо Text('Войти')
}
```

### ШАГ 3: Использовать ключи из .arb файлов

**НЕПРАВИЛЬНО ❌:**
```dart
Text('Войти')
Text('Регистрация')
Text('Email')
```

**ПРАВИЛЬНО ✅:**
```dart
Text(l10n.login)
Text(l10n.register)
Text(l10n.email)
```

---

## 🔧 КАК ДОБАВИТЬ НОВЫЕ ПЕРЕВОДЫ

### 1. Добавить ключ в `lib/l10n/app_ru.arb`:
```json
{
  "newKey": "Новый текст на русском"
}
```

### 2. Добавить перевод в `lib/l10n/app_kk.arb`:
```json
{
  "newKey": "Жаңа мәтін қазақша"
}
```

### 3. Перегенерировать файлы локализации:
```bash
flutter gen-l10n
```

### 4. Использовать в коде:
```dart
Text(l10n.newKey)
```

---

## 📋 СПИСОК ФАЙЛОВ ДЛЯ ОБНОВЛЕНИЯ

### Экраны, которые НУЖНО обновить с локализацией:

#### ✅ УЖЕ ОБНОВЛЕНЫ:
- `lib/presentation/screens/auth/login_screen.dart`
- `lib/presentation/screens/profile/profile_screen.dart`

#### ⏳ НУЖНО ОБНОВИТЬ:
- `lib/presentation/screens/auth/register_screen.dart`
- `lib/presentation/screens/home/home_screen.dart`
- `lib/presentation/screens/mood/add_mood_screen.dart`
- `lib/presentation/screens/statistics/statistics_screen.dart`
- `lib/presentation/screens/exercises/exercises_screen.dart`
- Все виджеты в `lib/presentation/widgets/`

### Шаблон для обновления экрана:

```dart
// 1. Добавить импорт
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// 2. В build методе получить l10n
@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  
  // 3. Заменить все захардкоженные тексты
  return Text(l10n.keyFromArb); // Вместо Text('Текст')
}
```

---

## 🎨 НАСТРОЙКА ТЕМ

### Файл: `lib/config/theme.dart`

Уже настроены:
- ✅ Светлая тема (`AppTheme.lightTheme`)
- ✅ Темная тема (`AppTheme.darkTheme`)
- ✅ Цветовые константы для эмоций
- ✅ Текстовые стили

Для изменения цветов темы отредактируйте этот файл.

---

## 🧪 ТЕСТИРОВАНИЕ

### Проверка смены языка:
1. Запустите приложение
2. Перейдите в Настройки
3. Выберите Казахский язык
4. **РЕЗУЛЬТАТ**: ВСЕ тексты должны поменяться на казахский
5. Выберите Русский язык
6. **РЕЗУЛЬТАТ**: ВСЕ тексты должны вернуться на русский

### Проверка смены темы:
1. Выберите светлую тему
2. **РЕЗУЛЬТАТ**: Белый фон, темный текст
3. Выберите темную тему
4. **РЕЗУЛЬТАТ**: Темный фон, светлый текст
5. Выберите системную тему
6. **РЕЗУЛЬТАТ**: Следует настройкам системы

### Проверка сохранения настроек:
1. Измените язык и тему
2. Закройте приложение
3. Откройте снова
4. **РЕЗУЛЬТАТ**: Выбранные язык и тема сохранились

---

## 🐛 УСТРАНЕНИЕ ПРОБЛЕМ

### Проблема: "AppLocalizations not found"
**Решение:**
```bash
flutter clean
flutter pub get
flutter gen-l10n
```

### Проблема: Тексты не меняются при смене языка
**Причина:** Тексты захардкожены (const Text('...'))
**Решение:** Заменить на `Text(l10n.key)` без `const`

### Проблема: Тема не применяется
**Решение:** Проверьте что используете `Consumer<SettingsProvider>` в `app.dart`

---

## 📚 ДОСТУПНЫЕ КЛЮЧИ ЛОКАЛИЗАЦИИ

Все ключи находятся в файлах:
- `lib/l10n/app_ru.arb` (русский)
- `lib/l10n/app_kk.arb` (казахский)

### Основные ключи:

#### Общие:
- `appTitle` - MoodTracker
- `home` - Главная / Басты бет
- `statistics` - Статистика
- `profile` - Профиль
- `settings` - Настройки / Баптаулар

#### Аутентификация:
- `login` - Войти / Кіру
- `register` - Регистрация / Тіркелу
- `email` - Email
- `password` - Пароль / Құпия сөз
- `logout` - Выйти / Шығу

#### Эмоции:
- `joy` - Радость / Қуаныш
- `sadness` - Грусть / Қайғы
- `anxiety` - Тревога / Алаңдаушылық
- `calm` - Спокойствие / Тыныштық
- `anger` - Гнев / Ашу

#### Действия:
- `save` - Сохранить / Сақтау
- `cancel` - Отмена / Болдырмау
- `delete` - Удалить / Өшіру
- `edit` - Редактировать / Өңдеу

#### Темы:
- `theme` - Тема / Тақырып
- `light` - Светлая / Ашық
- `dark` - Темная / Қараңғы
- `system` - Системная / Жүйелік

#### Языки:
- `language` - Язык / Тіл
- `russian` - Русский
- `kazakh` - Қазақша

---

## 🎯 СЛЕДУЮЩИЕ ШАГИ

1. **Обновите остальные экраны** - используйте шаблон выше
2. **Протестируйте все функции** - убедитесь что локализация работает везде
3. **Добавьте недостающие переводы** - если какие-то тексты не переведены
4. **Настройте цвета темы** - если нужны другие цвета

---

## 💡 ПОЛЕЗНЫЕ КОМАНДЫ

```bash
# Установить зависимости
flutter pub get

# Сгенерировать локализацию
flutter gen-l10n

# Очистить кеш и пересобрать
flutter clean
flutter pub get
flutter gen-l10n

# Запустить приложение
flutter run

# Запустить на конкретном устройстве
flutter run -d edge
flutter run -d windows
flutter run -d chrome
```

---

## ✨ ГОТОВО!

Теперь ваше приложение поддерживает:
- ✅ 2 языка (Русский и Казахский)
- ✅ 3 режима темы (Светлая, Темная, Системная)
- ✅ Сохранение настроек
- ✅ Мгновенную смену языка и темы без перезапуска

**Осталось только обновить остальные экраны с локализацией!** 🚀
