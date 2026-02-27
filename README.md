# 🌈 MoodTracker - Трекер настроения

**MoodTracker** - это мобильное приложение на Flutter для ежедневного отслеживания настроения и психологического состояния с поддержкой русского и казахского языков.

## 📋 Оглавление

1. [Описание проекта](#описание-проекта)
2. [Технологический стек](#технологический-стек)
3. [Функциональность](#функциональность)
4. [Установка](#установка)
5. [Настройка Backend](#настройка-backend)
6. [Настройка Flutter](#настройка-flutter)
7. [Запуск проекта](#запуск-проекта)
8. [Структура проекта](#структура-проекта)
9. [Тестирование](#тестирование)
10. [API документация](#api-документация)
11. [Решение проблем](#решение-проблем)

---

## 📖 Описание проекта

MoodTracker помогает пользователям:
- ✅ Отслеживать ежедневное настроение
- 📊 Анализировать эмоциональные паттерны
- 📈 Просматривать статистику за разные периоды
- 🔔 Получать напоминания
- 🧘 Практиковать упражнения для улучшения настроения
- 🌐 Использовать приложение на русском или казахском языке

---

## 🛠 Технологический стек

### Frontend (Mobile)
- **Framework**: Flutter 3.x
- **Language**: Dart
- **State Management**: Provider
- **Navigation**: GoRouter
- **HTTP**: http, dio
- **Charts**: fl_chart
- **Local Storage**: shared_preferences, flutter_secure_storage

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: PostgreSQL
- **ORM**: Prisma
- **Authentication**: JWT (jsonwebtoken)
- **Password Hashing**: bcrypt

---

## ✨ Функциональность

### Аутентификация
- ✅ Регистрация с email и паролем
- ✅ Авторизация с JWT токенами
- ✅ Профиль пользователя

### Дневник настроения
- ✅ Выбор эмоции (радость, грусть, тревога, спокойствие, гнев)
- ✅ Шкала интенсивности (1-10)
- ✅ Текстовые заметки
- ✅ Добавление тегов
- ✅ Дата и время записи

### Статистика и аналитика
- ✅ График изменения настроения
- ✅ Круговая диаграмма распределения эмоций
- ✅ Средняя интенсивность
- ✅ Популярные теги

### Дополнительно
- ✅ Напоминания
- ✅ Дыхательные упражнения
- ✅ Медитация с таймером
- ✅ Позитивные аффирмации
- ✅ Поддержка русского и казахского языков

---

## 📦 Установка

### Предварительные требования

1. **Flutter SDK** (версия 3.5.4 или выше)
   - Скачать: https://flutter.dev/docs/get-started/install
   - Проверить установку: `flutter doctor`

2. **Node.js** (версия 18 или выше)
   - Скачать: https://nodejs.org/
   - Проверить: `node --version` и `npm --version`

3. **PostgreSQL** (версия 14 или выше)
   - Скачать: https://www.postgresql.org/download/
   - Или использовать **pgAdmin** для управления

4. **Android Studio** или **VS Code**
   - Android Studio: https://developer.android.com/studio
   - VS Code: https://code.visualstudio.com/

---

## 🗄️ Настройка Backend

### Шаг 1: Установка PostgreSQL и создание базы данных

#### Windows:
1. Установите PostgreSQL с официального сайта
2. Запустите **pgAdmin**
3. Создайте новую базу данных:
   - Имя: `moodtracker`
   - Владелец: `postgres` (или создайте нового пользователя)

#### Создание пользователя и базы данных через SQL:
```sql
CREATE USER moodtracker_user WITH PASSWORD 'your_password';
CREATE DATABASE moodtracker OWNER moodtracker_user;
GRANT ALL PRIVILEGES ON DATABASE moodtracker TO moodtracker_user;
```

### Шаг 2: Настройка Backend проекта

```bash
# Перейдите в папку backend
cd server

# Установите зависимости
npm install

# Скопируйте .env.example в .env
copy .env.example .env
```

### Шаг 3: Настройка .env файла

Откройте файл `server/.env` и измените параметры:

```env
# Замените username, password, и localhost на ваши данные
DATABASE_URL="postgresql://moodtracker_user:your_password@localhost:5432/moodtracker?schema=public"

PORT=3000
NODE_ENV=development

# Сгенерируйте свой секретный ключ (любая длинная случайная строка)
JWT_SECRET=your_super_secret_jwt_key_here_change_this_in_production

JWT_EXPIRES_IN=604800
FRONTEND_URL=http://localhost:8080
```

### Шаг 4: Выполнение миграций Prisma

```bash
# Генерация Prisma Client
npx prisma generate

# Применение миграций к базе данных
npx prisma migrate dev --name init

# (Опционально) Открыть Prisma Studio для просмотра данных
npx prisma studio
```

### Шаг 5: Запуск Backend сервера

```bash
# Запуск в режиме разработки
npm run dev

# Или обычный запуск
npm start
```

Сервер запустится на `http://localhost:3000`

---

## 📱 Настройка Flutter

### Шаг 1: Установка зависимостей

```bash
# В корневой папке проекта (kais)
flutter pub get
```

### Шаг 2: Настройка API URL

Откройте файл `lib/config/constants.dart` и измените `baseUrl` если нужно:

```dart
static const String baseUrl = 'http://localhost:3000/api';
```

**Для Android эмулятора используйте:**
```dart
static const String baseUrl = 'http://10.0.2.2:3000/api';
```

**Для реального устройства используйте IP вашего компьютера:**
```dart
static const String baseUrl = 'http://192.168.1.XXX:3000/api';
```

### Шаг 3: Запуск приложения

```bash
# Проверить подключенные устройства
flutter devices

# Запустить на конкретном устройстве
flutter run -d <device_id>

# Или просто
flutter run
```

---

## 🚀 Запуск проекта

### Полный порядок запуска:

1. **Запустите PostgreSQL**
   - Убедитесь, что служба PostgreSQL запущена

2. **Запустите Backend**
   ```bash
   cd server
   npm run dev
   ```
   Вы должны увидеть:
   ```
   🚀 MoodTracker Backend запущен!
   📡 Сервер работает на порту: 3000
   ```

3. **Запустите Flutter приложение**
   ```bash
   flutter run
   ```

4. **Создайте аккаунт**
   - Откройте приложение
   - Нажмите "Зарегистрироваться"
   - Введите данные и создайте аккаунт

---

## 📂 Структура проекта

```
kais/
├── lib/                          # Flutter приложение
│   ├── config/                   # Конфигурация
│   │   ├── constants.dart
│   │   ├── theme.dart
│   │   └── routes.dart
│   ├── data/                     # Данные
│   │   ├── models/              # Модели данных
│   │   └── services/            # API и Storage сервисы
│   ├── l10n/                     # Локализация
│   │   ├── app_ru.arb
│   │   └── app_kk.arb
│   ├── presentation/             # UI слой
│   │   ├── providers/           # State management
│   │   └── screens/             # Экраны приложения
│   ├── app.dart
│   └── main.dart
│
├── server/                       # Backend
│   ├── prisma/                   # Prisma ORM
│   │   └── schema.prisma
│   ├── src/
│   │   ├── config/              # Конфигурация
│   │   ├── controllers/         # Контроллеры
│   │   ├── middleware/          # Middleware
│   │   ├── routes/              # Маршруты API
│   │   └── server.js            # Главный файл сервера
│   ├── .env                      # Переменные окружения
│   └── package.json
│
├── pubspec.yaml                  # Flutter зависимости
└── README.md                     # Документация
│
├── test/                          # Flutter тесты
│   ├── models/                  # Тесты моделей данных
│   │   ├── mood_entry_model_test.dart
│   │   ├── user_model_test.dart
│   │   └── reminder_model_test.dart
│   ├── config/                  # Тесты конфигурации
│   │   └── constants_test.dart
│   ├── services/                # Тесты сервисов
│   │   └── api_service_test.dart
│   └── widget_test.dart         # Главный файл тестов
```

---

## 🧪 Тестирование

Проект имеет полноценное покрытие тестами для обеих частей: **Flutter (frontend)** и **Node.js (backend)**.

### Структура тестов

```
kais/
├── test/                              # Flutter Unit-тесты (144 теста)
│   ├── models/                        # Тесты моделей данных
│   │   ├── mood_entry_model_test.dart # MoodEntry: fromJson, toJson, copyWith, формат
│   │   ├── user_model_test.dart       # User: fromJson, toJson, copyWith, roundtrip
│   │   └── reminder_model_test.dart   # Reminder: fromJson, toJson, isActiveOnDay
│   ├── config/
│   │   └── constants_test.dart        # AppConstants: эмоции, локализация, периоды
│   ├── services/
│   │   └── api_service_test.dart      # ApiService: конструктор, токены, ApiException
│   └── widget_test.dart               # Главный runner всех тестов
│
└── server/tests/                      # Backend тесты Jest (33 теста)
    ├── jwt.test.js                    # JWT: генерация, верификация токенов
    ├── auth.middleware.test.js        # Middleware: авторизация, Bearer-токен
    └── validation.test.js             # Валидация: email, пароль, эмоции, дни
```

### Запуск Flutter тестов

```bash
# Запуск всех тестов
flutter test

# Запуск с детальным выводом
flutter test --reporter expanded

# Запуск конкретного файла тестов
flutter test test/models/mood_entry_model_test.dart

# Запуск тестов с покрытием кода
flutter test --coverage
```

### Запуск Backend тестов

```bash
# Перейти в папку сервера
cd server

# Запуск всех тестов
npm test

# Запуск тестов в режиме наблюдения
npm run test:watch
```

### Что тестируется

#### Flutter (144 теста)

| Категория | Файл | Кол-во | Описание |
|-----------|------|--------|----------|
| **Модели** | `mood_entry_model_test.dart` | 17 | Создание из JSON, сериализация, форматирование даты/времени, copyWith |
| **Модели** | `user_model_test.dart` | 12 | JSON парсинг, значения по умолчанию, JSON roundtrip |
| **Модели** | `reminder_model_test.dart` | 16 | Парсинг, дни недели (isActiveOnDay), формат времени |
| **Конфигурация** | `constants_test.dart` | 15 | Эмоции, локализация (ru/kk), периоды, таймауты |
| **Сервисы** | `api_service_test.dart` | 8 | Конструктор, управление токенами, ApiException |

#### Backend Jest (33 теста)

| Категория | Файл | Кол-во | Описание |
|-----------|------|--------|----------|
| **JWT** | `jwt.test.js` | 8 | Генерация токенов, верификация, обработка ошибок |
| **Middleware** | `auth.middleware.test.js` | 6 | Проверка Bearer токена, 401/403 ответы |
| **Валидация** | `validation.test.js` | 19 | Email, пароль, эмоции, интенсивность, дни, язык |

### Используемые инструменты

| Инструмент | Описание | Сторона |
|------------|----------|---------|
| `flutter_test` | Встроенный фреймворк тестирования Flutter | Frontend |
| `mockito` | Библиотека для создания моков и стабов | Frontend |
| `Jest` | Фреймворк тестирования для Node.js | Backend |
| `@jest/globals` | ES Modules поддержка для Jest | Backend |

---

## 📚 API Документация

### Base URL
```
http://localhost:3000/api
```

### Endpoints

#### Аутентификация

**POST** `/auth/register` - Регистрация
```json
{
  "email": "user@example.com",
  "password": "password123",
  "name": "Имя",
  "language": "ru"
}
```

**POST** `/auth/login` - Авторизация
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**GET** `/auth/profile` - Получить профиль (требует токен)

**PUT** `/auth/profile` - Обновить профиль (требует токен)

#### Записи настроения

**POST** `/moods` - Создать запись
```json
{
  "emotion": "joy",
  "intensity": 8,
  "note": "Отличный день!",
  "entryDate": "2024-01-15",
  "entryTime": "14:30:00",
  "tags": ["работа", "семья"]
}
```

**GET** `/moods` - Получить записи

**GET** `/moods/:id` - Получить одну запись

**PUT** `/moods/:id` - Обновить запись

**DELETE** `/moods/:id` - Удалить запись

#### Статистика

**GET** `/statistics?period=week` - Получить статистику

**GET** `/statistics/tags` - Популярные теги

**GET** `/statistics/patterns` - Паттерны

#### Напоминания

**POST** `/reminders` - Создать напоминание

**GET** `/reminders` - Получить напоминания

**PUT** `/reminders/:id` - Обновить напоминание

**DELETE** `/reminders/:id` - Удалить напоминание

---

## 🔧 Решение проблем

### Backend не запускается

**Проблема**: `Error: P1001: Can't reach database server`

**Решение**:
1. Проверьте, что PostgreSQL запущен
2. Проверьте правильность DATABASE_URL в .env
3. Убедитесь, что база данных создана

### Flutter не может подключиться к API

**Проблема**: `Connection refused` или `Network error`

**Решение**:
1. Для Android эмулятора используйте `http://10.0.2.2:3000/api`
2. Для физического устройства используйте IP вашего компьютера
3. Убедитесь, что Backend запущен и работает
4. Проверьте firewall настройки

### Ошибки при установке зависимостей

**Flutter**:
```bash
flutter clean
flutter pub get
```

**Node.js**:
```bash
cd server
rm -rf node_modules
npm install
```

### Prisma ошибки

```bash
cd server
npx prisma generate
npx prisma migrate reset
npx prisma migrate dev
```

---

## 📝 Дополнительные команды

### Backend

```bash
# Просмотр базы данных через Prisma Studio
npx prisma studio

# Создание новой миграции
npx prisma migrate dev --name migration_name

# Применение миграций в production
npx prisma migrate deploy

# Сброс базы данных
npx prisma migrate reset

# Запуск тестов
npm test

# Запуск тестов в режиме наблюдения
npm run test:watch
```

### Flutter

```bash
# Анализ кода
flutter analyze

# Форматирование кода
flutter format lib/

# Запуск всех тестов
flutter test

# Запуск тестов с покрытием
flutter test --coverage

# Сборка APK
flutter build apk --release

# Сборка для iOS
flutter build ios --release

# Очистка проекта
flutter clean
```

---

## 👥 Автор

Создано с ❤️ для отслеживания психологического здоровья

## 📄 Лицензия

MIT License

---

## 🌟 Будущие улучшения

- [ ] Экспорт данных в PDF
- [ ] Облачное хранилище фотографий
- [ ] Социальные функции
- [ ] Интеграция с носимыми устройствами
- [ ] Больше языков
- [ ] Темная тема
- [ ] Биометрическая аутентификация

---

**Приятного использования! Следите за своим настроением! 😊**
