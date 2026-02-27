import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('kk'),
    Locale('ru')
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'MoodTracker'**
  String get appTitle;

  /// No description provided for @appDescription.
  ///
  /// In ru, this message translates to:
  /// **'Трекер настроения'**
  String get appDescription;

  /// No description provided for @home.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get home;

  /// No description provided for @statistics.
  ///
  /// In ru, this message translates to:
  /// **'Статистика'**
  String get statistics;

  /// No description provided for @profile.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get profile;

  /// No description provided for @exercises.
  ///
  /// In ru, this message translates to:
  /// **'Упражнения'**
  String get exercises;

  /// No description provided for @settings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settings;

  /// No description provided for @login.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get login;

  /// No description provided for @register.
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрироваться'**
  String get register;

  /// No description provided for @motivation.
  ///
  /// In ru, this message translates to:
  /// **'Мотивация'**
  String get motivation;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logout;

  /// No description provided for @email.
  ///
  /// In ru, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get password;

  /// No description provided for @name.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get name;

  /// No description provided for @confirmPassword.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите пароль'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In ru, this message translates to:
  /// **'Забыли пароль?'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In ru, this message translates to:
  /// **'Еще нет аккаунта?'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт?'**
  String get haveAccount;

  /// No description provided for @welcome.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать!'**
  String get welcome;

  /// No description provided for @welcomeBack.
  ///
  /// In ru, this message translates to:
  /// **'С возвращением!'**
  String get welcomeBack;

  /// No description provided for @loginPrompt.
  ///
  /// In ru, this message translates to:
  /// **'Войдите в свой аккаунт'**
  String get loginPrompt;

  /// No description provided for @registerPrompt.
  ///
  /// In ru, this message translates to:
  /// **'Создайте новый аккаунт'**
  String get registerPrompt;

  /// No description provided for @howAreYouFeeling.
  ///
  /// In ru, this message translates to:
  /// **'Как вы себя чувствуете?'**
  String get howAreYouFeeling;

  /// No description provided for @selectEmotion.
  ///
  /// In ru, this message translates to:
  /// **'Выберите эмоцию'**
  String get selectEmotion;

  /// No description provided for @intensity.
  ///
  /// In ru, this message translates to:
  /// **'Интенсивность'**
  String get intensity;

  /// No description provided for @addNote.
  ///
  /// In ru, this message translates to:
  /// **'Добавить заметку'**
  String get addNote;

  /// No description provided for @addPhoto.
  ///
  /// In ru, this message translates to:
  /// **'Добавить фото'**
  String get addPhoto;

  /// No description provided for @addTags.
  ///
  /// In ru, this message translates to:
  /// **'Добавить теги'**
  String get addTags;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ru, this message translates to:
  /// **'Редактировать'**
  String get edit;

  /// No description provided for @joy.
  ///
  /// In ru, this message translates to:
  /// **'Радость'**
  String get joy;

  /// No description provided for @sadness.
  ///
  /// In ru, this message translates to:
  /// **'Грусть'**
  String get sadness;

  /// No description provided for @anxiety.
  ///
  /// In ru, this message translates to:
  /// **'Тревога'**
  String get anxiety;

  /// No description provided for @calm.
  ///
  /// In ru, this message translates to:
  /// **'Спокойствие'**
  String get calm;

  /// No description provided for @anger.
  ///
  /// In ru, this message translates to:
  /// **'Гнев'**
  String get anger;

  /// No description provided for @today.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ru, this message translates to:
  /// **'Вчера'**
  String get yesterday;

  /// No description provided for @thisWeek.
  ///
  /// In ru, this message translates to:
  /// **'На этой неделе'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In ru, this message translates to:
  /// **'В этом месяце'**
  String get thisMonth;

  /// No description provided for @moodHistory.
  ///
  /// In ru, this message translates to:
  /// **'История настроения'**
  String get moodHistory;

  /// No description provided for @noEntries.
  ///
  /// In ru, this message translates to:
  /// **'Нет записей'**
  String get noEntries;

  /// No description provided for @statisticsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Статистика'**
  String get statisticsTitle;

  /// No description provided for @emotionDistribution.
  ///
  /// In ru, this message translates to:
  /// **'Распределение эмоций'**
  String get emotionDistribution;

  /// No description provided for @totalEntries.
  ///
  /// In ru, this message translates to:
  /// **'Всего записей'**
  String get totalEntries;

  /// No description provided for @reminders.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания'**
  String get reminders;

  /// No description provided for @addReminder.
  ///
  /// In ru, this message translates to:
  /// **'Добавить напоминание'**
  String get addReminder;

  /// No description provided for @exercisesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Упражнения и техники'**
  String get exercisesTitle;

  /// No description provided for @breathingExercises.
  ///
  /// In ru, this message translates to:
  /// **'Дыхательные упражнения'**
  String get breathingExercises;

  /// No description provided for @meditation.
  ///
  /// In ru, this message translates to:
  /// **'Медитация'**
  String get meditation;

  /// No description provided for @profileTitle.
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get profileTitle;

  /// No description provided for @editProfile.
  ///
  /// In ru, this message translates to:
  /// **'Редактировать профиль'**
  String get editProfile;

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In ru, this message translates to:
  /// **'Темная'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In ru, this message translates to:
  /// **'Системная'**
  String get system;

  /// No description provided for @russian.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get russian;

  /// No description provided for @kazakh.
  ///
  /// In ru, this message translates to:
  /// **'Қазақша'**
  String get kazakh;

  /// No description provided for @error.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get error;

  /// No description provided for @success.
  ///
  /// In ru, this message translates to:
  /// **'Успешно'**
  String get success;

  /// No description provided for @loading.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка...'**
  String get loading;

  /// No description provided for @invalidEmail.
  ///
  /// In ru, this message translates to:
  /// **'Введите корректный email'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In ru, this message translates to:
  /// **'Пароль слишком короткий'**
  String get passwordTooShort;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordsDoNotMatch;

  /// No description provided for @fieldRequired.
  ///
  /// In ru, this message translates to:
  /// **'Обязательное поле'**
  String get fieldRequired;

  /// No description provided for @loginSuccess.
  ///
  /// In ru, this message translates to:
  /// **'Вы успешно вошли!'**
  String get loginSuccess;

  /// No description provided for @registerSuccess.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация прошла успешно!'**
  String get registerSuccess;

  /// No description provided for @loginError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка входа'**
  String get loginError;

  /// No description provided for @registerError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка регистрации'**
  String get registerError;

  /// No description provided for @moodSaved.
  ///
  /// In ru, this message translates to:
  /// **'Настроение сохранено!'**
  String get moodSaved;

  /// No description provided for @networkError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сети. Проверьте подключение к интернету.'**
  String get networkError;

  /// No description provided for @goodMorning.
  ///
  /// In ru, this message translates to:
  /// **'Доброе утро'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In ru, this message translates to:
  /// **'Добрый день'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In ru, this message translates to:
  /// **'Добрый вечер'**
  String get goodEvening;

  /// No description provided for @howAreYouFeelingToday.
  ///
  /// In ru, this message translates to:
  /// **'Как вы себя чувствуете сегодня?'**
  String get howAreYouFeelingToday;

  /// No description provided for @recordMood.
  ///
  /// In ru, this message translates to:
  /// **'Записать настроение'**
  String get recordMood;

  /// No description provided for @add.
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get add;

  /// No description provided for @total.
  ///
  /// In ru, this message translates to:
  /// **'Всего'**
  String get total;

  /// No description provided for @latestEntry.
  ///
  /// In ru, this message translates to:
  /// **'Последняя запись'**
  String get latestEntry;

  /// No description provided for @noEntriesYet.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет записей'**
  String get noEntriesYet;

  /// No description provided for @startTrackingMood.
  ///
  /// In ru, this message translates to:
  /// **'Начните отслеживать свое настроение!'**
  String get startTrackingMood;

  /// No description provided for @createFirstEntry.
  ///
  /// In ru, this message translates to:
  /// **'Создать первую запись'**
  String get createFirstEntry;

  /// No description provided for @recentEntries.
  ///
  /// In ru, this message translates to:
  /// **'Последние записи'**
  String get recentEntries;

  /// No description provided for @allEntries.
  ///
  /// In ru, this message translates to:
  /// **'Все записи'**
  String get allEntries;

  /// No description provided for @user.
  ///
  /// In ru, this message translates to:
  /// **'Пользователь'**
  String get user;

  /// No description provided for @notifications.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notifications;

  /// No description provided for @dailyReminders.
  ///
  /// In ru, this message translates to:
  /// **'Ежедневные напоминания'**
  String get dailyReminders;

  /// No description provided for @data.
  ///
  /// In ru, this message translates to:
  /// **'Данные'**
  String get data;

  /// No description provided for @exportData.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт данных'**
  String get exportData;

  /// No description provided for @downloadPdf.
  ///
  /// In ru, this message translates to:
  /// **'Скачать в PDF'**
  String get downloadPdf;

  /// No description provided for @backup.
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get backup;

  /// No description provided for @saveToCloud.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить в облако'**
  String get saveToCloud;

  /// No description provided for @aboutApp.
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get aboutApp;

  /// No description provided for @privacyPolicy.
  ///
  /// In ru, this message translates to:
  /// **'Политика конфиденциальности'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In ru, this message translates to:
  /// **'Условия использования'**
  String get termsOfUse;

  /// No description provided for @appVersion.
  ///
  /// In ru, this message translates to:
  /// **'Версия'**
  String get appVersion;

  /// No description provided for @confirmLogout.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите выйти?'**
  String get confirmLogout;

  /// No description provided for @close.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get close;

  /// No description provided for @selectLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Выберите язык'**
  String get selectLanguage;

  /// No description provided for @appDescriptionFull.
  ///
  /// In ru, this message translates to:
  /// **'Приложение для отслеживания настроения и эмоций'**
  String get appDescriptionFull;

  /// No description provided for @exportingData.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт данных...'**
  String get exportingData;

  /// No description provided for @creatingBackup.
  ///
  /// In ru, this message translates to:
  /// **'Создание резервной копии...'**
  String get creatingBackup;

  /// No description provided for @addMood.
  ///
  /// In ru, this message translates to:
  /// **'Добавить настроение'**
  String get addMood;

  /// No description provided for @howIsYourMood.
  ///
  /// In ru, this message translates to:
  /// **'Как твое настроение?'**
  String get howIsYourMood;

  /// No description provided for @chooseEmotion.
  ///
  /// In ru, this message translates to:
  /// **'Выбери эмоцию, которую ты сейчас чувствуешь'**
  String get chooseEmotion;

  /// No description provided for @howStrong.
  ///
  /// In ru, this message translates to:
  /// **'Насколько сильно?'**
  String get howStrong;

  /// No description provided for @rateIntensity.
  ///
  /// In ru, this message translates to:
  /// **'Оцени интенсивность своих эмоций'**
  String get rateIntensity;

  /// No description provided for @weak.
  ///
  /// In ru, this message translates to:
  /// **'Слабо'**
  String get weak;

  /// No description provided for @strong.
  ///
  /// In ru, this message translates to:
  /// **'Сильно'**
  String get strong;

  /// No description provided for @whatHappened.
  ///
  /// In ru, this message translates to:
  /// **'Что произошло?'**
  String get whatHappened;

  /// No description provided for @tellAboutFeeling.
  ///
  /// In ru, this message translates to:
  /// **'Расскажи о своих чувствах (необязательно)'**
  String get tellAboutFeeling;

  /// No description provided for @writeAboutSoul.
  ///
  /// In ru, this message translates to:
  /// **'Напиши, что у тебя на душе...'**
  String get writeAboutSoul;

  /// No description provided for @chooseCategories.
  ///
  /// In ru, this message translates to:
  /// **'Выбери категории (необязательно)'**
  String get chooseCategories;

  /// No description provided for @back.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get back;

  /// No description provided for @next.
  ///
  /// In ru, this message translates to:
  /// **'Далее'**
  String get next;

  /// No description provided for @overview.
  ///
  /// In ru, this message translates to:
  /// **'Обзор'**
  String get overview;

  /// No description provided for @avgIntensity.
  ///
  /// In ru, this message translates to:
  /// **'Средний балл'**
  String get avgIntensity;

  /// No description provided for @bestDay.
  ///
  /// In ru, this message translates to:
  /// **'Лучший день'**
  String get bestDay;

  /// No description provided for @dayStreak.
  ///
  /// In ru, this message translates to:
  /// **'Серия дней'**
  String get dayStreak;

  /// No description provided for @moodTimeline.
  ///
  /// In ru, this message translates to:
  /// **'График настроений'**
  String get moodTimeline;

  /// No description provided for @insights.
  ///
  /// In ru, this message translates to:
  /// **'Инсайты'**
  String get insights;

  /// No description provided for @activityMonthly.
  ///
  /// In ru, this message translates to:
  /// **'Активность за месяц'**
  String get activityMonthly;

  /// No description provided for @noData.
  ///
  /// In ru, this message translates to:
  /// **'Недостаточно данных'**
  String get noData;

  /// No description provided for @friday.
  ///
  /// In ru, this message translates to:
  /// **'Пятница'**
  String get friday;

  /// No description provided for @week.
  ///
  /// In ru, this message translates to:
  /// **'Неделя'**
  String get week;

  /// No description provided for @month.
  ///
  /// In ru, this message translates to:
  /// **'Месяц'**
  String get month;

  /// No description provided for @year.
  ///
  /// In ru, this message translates to:
  /// **'Год'**
  String get year;

  /// No description provided for @insightHappyFriday.
  ///
  /// In ru, this message translates to:
  /// **'Ты чаще всего счастлив по пятницам!'**
  String get insightHappyFriday;

  /// No description provided for @insightSport.
  ///
  /// In ru, this message translates to:
  /// **'Спорт улучшает твое настроение на 23%'**
  String get insightSport;

  /// No description provided for @insightLateNight.
  ///
  /// In ru, this message translates to:
  /// **'После 10 вечера настроение ухудшается'**
  String get insightLateNight;

  /// No description provided for @relaxation.
  ///
  /// In ru, this message translates to:
  /// **'Релаксация'**
  String get relaxation;

  /// No description provided for @squareBreathing.
  ///
  /// In ru, this message translates to:
  /// **'Квадратное дыхание'**
  String get squareBreathing;

  /// No description provided for @squareBreathingDesc.
  ///
  /// In ru, this message translates to:
  /// **'Вдох-4, задержка-4, выдох-4, задержка-4'**
  String get squareBreathingDesc;

  /// No description provided for @technique478.
  ///
  /// In ru, this message translates to:
  /// **'4-7-8 техника'**
  String get technique478;

  /// No description provided for @technique478Desc.
  ///
  /// In ru, this message translates to:
  /// **'Вдох-4, задержка-7, выдох-8'**
  String get technique478Desc;

  /// No description provided for @deepBreathing.
  ///
  /// In ru, this message translates to:
  /// **'Глубокое дыхание'**
  String get deepBreathing;

  /// No description provided for @deepBreathingDesc.
  ///
  /// In ru, this message translates to:
  /// **'Медленные глубокие вдохи и выдохи'**
  String get deepBreathingDesc;

  /// No description provided for @bodyScan.
  ///
  /// In ru, this message translates to:
  /// **'Сканирование тела'**
  String get bodyScan;

  /// No description provided for @bodyScanDesc.
  ///
  /// In ru, this message translates to:
  /// **'Осознанное внимание к каждой части тела'**
  String get bodyScanDesc;

  /// No description provided for @mindfulness.
  ///
  /// In ru, this message translates to:
  /// **'Осознанность'**
  String get mindfulness;

  /// No description provided for @mindfulnessDesc.
  ///
  /// In ru, this message translates to:
  /// **'Фокус на настоящем моменте'**
  String get mindfulnessDesc;

  /// No description provided for @lovingKindness.
  ///
  /// In ru, this message translates to:
  /// **'Любящая доброта'**
  String get lovingKindness;

  /// No description provided for @lovingKindnessDesc.
  ///
  /// In ru, this message translates to:
  /// **'Медитация сострадания к себе и другим'**
  String get lovingKindnessDesc;

  /// No description provided for @progressiveRelaxation.
  ///
  /// In ru, this message translates to:
  /// **'Прогрессивная релаксация'**
  String get progressiveRelaxation;

  /// No description provided for @progressiveRelaxationDesc.
  ///
  /// In ru, this message translates to:
  /// **'Последовательное напряжение и расслабление мышц'**
  String get progressiveRelaxationDesc;

  /// No description provided for @visualization.
  ///
  /// In ru, this message translates to:
  /// **'Визуализация'**
  String get visualization;

  /// No description provided for @visualizationDesc.
  ///
  /// In ru, this message translates to:
  /// **'Представление спокойного места'**
  String get visualizationDesc;

  /// No description provided for @yogaNidra.
  ///
  /// In ru, this message translates to:
  /// **'Йога-нидра'**
  String get yogaNidra;

  /// No description provided for @yogaNidraDesc.
  ///
  /// In ru, this message translates to:
  /// **'Глубокая релаксация в положении лежа'**
  String get yogaNidraDesc;

  /// No description provided for @easy.
  ///
  /// In ru, this message translates to:
  /// **'Легко'**
  String get easy;

  /// No description provided for @medium.
  ///
  /// In ru, this message translates to:
  /// **'Средне'**
  String get medium;

  /// No description provided for @hard.
  ///
  /// In ru, this message translates to:
  /// **'Сложно'**
  String get hard;

  /// No description provided for @minutes.
  ///
  /// In ru, this message translates to:
  /// **'минут'**
  String get minutes;

  /// No description provided for @inhale.
  ///
  /// In ru, this message translates to:
  /// **'Вдох'**
  String get inhale;

  /// No description provided for @start.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get start;

  /// No description provided for @tagWork.
  ///
  /// In ru, this message translates to:
  /// **'Работа'**
  String get tagWork;

  /// No description provided for @tagFamily.
  ///
  /// In ru, this message translates to:
  /// **'Семья'**
  String get tagFamily;

  /// No description provided for @tagHealth.
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get tagHealth;

  /// No description provided for @tagFriends.
  ///
  /// In ru, this message translates to:
  /// **'Друзья'**
  String get tagFriends;

  /// No description provided for @tagHobby.
  ///
  /// In ru, this message translates to:
  /// **'Хобби'**
  String get tagHobby;

  /// No description provided for @tagSport.
  ///
  /// In ru, this message translates to:
  /// **'Спорт'**
  String get tagSport;

  /// No description provided for @tagStudy.
  ///
  /// In ru, this message translates to:
  /// **'Учеба'**
  String get tagStudy;

  /// No description provided for @tagRest.
  ///
  /// In ru, this message translates to:
  /// **'Отдых'**
  String get tagRest;

  /// No description provided for @suggestionWork.
  ///
  /// In ru, this message translates to:
  /// **'Работа'**
  String get suggestionWork;

  /// No description provided for @suggestionFamily.
  ///
  /// In ru, this message translates to:
  /// **'Семья'**
  String get suggestionFamily;

  /// No description provided for @suggestionHealth.
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get suggestionHealth;

  /// No description provided for @suggestionFriends.
  ///
  /// In ru, this message translates to:
  /// **'Друзья'**
  String get suggestionFriends;

  /// No description provided for @moodDetails.
  ///
  /// In ru, this message translates to:
  /// **'Детали настроения'**
  String get moodDetails;

  /// No description provided for @dateTime.
  ///
  /// In ru, this message translates to:
  /// **'Дата и время'**
  String get dateTime;

  /// No description provided for @note.
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get note;

  /// No description provided for @tags.
  ///
  /// In ru, this message translates to:
  /// **'Теги'**
  String get tags;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить запись?'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmDesc.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите удалить эту запись настроения?'**
  String get deleteConfirmDesc;

  /// No description provided for @entryDeleted.
  ///
  /// In ru, this message translates to:
  /// **'Запись удалена'**
  String get entryDeleted;

  /// No description provided for @editInDevelopment.
  ///
  /// In ru, this message translates to:
  /// **'Редактирование в разработке'**
  String get editInDevelopment;

  /// No description provided for @orLoginWith.
  ///
  /// In ru, this message translates to:
  /// **'Или войти через'**
  String get orLoginWith;

  /// No description provided for @trackEmotions.
  ///
  /// In ru, this message translates to:
  /// **'Отслеживай свои эмоции'**
  String get trackEmotions;

  /// No description provided for @emailError.
  ///
  /// In ru, this message translates to:
  /// **'Введите email'**
  String get emailError;

  /// No description provided for @passwordError.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль'**
  String get passwordError;

  /// No description provided for @passwordLengthError.
  ///
  /// In ru, this message translates to:
  /// **'Пароль должен быть не менее 6 символов'**
  String get passwordLengthError;

  /// No description provided for @registrationInDevelopment.
  ///
  /// In ru, this message translates to:
  /// **'Регистрация в разработке'**
  String get registrationInDevelopment;

  /// No description provided for @createAccount.
  ///
  /// In ru, this message translates to:
  /// **'Создать аккаунт'**
  String get createAccount;

  /// No description provided for @startTracking.
  ///
  /// In ru, this message translates to:
  /// **'Начните отслеживать свое настроение'**
  String get startTracking;

  /// No description provided for @passwordMismatch.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get passwordMismatch;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт?'**
  String get alreadyHaveAccount;

  /// No description provided for @registrationError.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка регистрации'**
  String get registrationError;

  /// No description provided for @nameError.
  ///
  /// In ru, this message translates to:
  /// **'Введите имя'**
  String get nameError;

  /// No description provided for @goodNight.
  ///
  /// In ru, this message translates to:
  /// **'Доброй ночи'**
  String get goodNight;

  /// No description provided for @quote1.
  ///
  /// In ru, this message translates to:
  /// **'Каждый день - новая возможность! 🌟'**
  String get quote1;

  /// No description provided for @quote2.
  ///
  /// In ru, this message translates to:
  /// **'Ты справишься! 💪'**
  String get quote2;

  /// No description provided for @quote3.
  ///
  /// In ru, this message translates to:
  /// **'Береги себя и свои эмоции 💙'**
  String get quote3;

  /// No description provided for @quote4.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня отличный день! ☀️'**
  String get quote4;

  /// No description provided for @quote5.
  ///
  /// In ru, this message translates to:
  /// **'Твои чувства важны 🌈'**
  String get quote5;

  /// No description provided for @quickActions.
  ///
  /// In ru, this message translates to:
  /// **'Быстрые действия'**
  String get quickActions;

  /// No description provided for @moodCalendar.
  ///
  /// In ru, this message translates to:
  /// **'Календарь настроений'**
  String get moodCalendar;

  /// No description provided for @weeklyMood.
  ///
  /// In ru, this message translates to:
  /// **'Настроение за неделю'**
  String get weeklyMood;

  /// No description provided for @journal.
  ///
  /// In ru, this message translates to:
  /// **'Журнал'**
  String get journal;

  /// No description provided for @journalInDevelopment.
  ///
  /// In ru, this message translates to:
  /// **'Журнал в разработке'**
  String get journalInDevelopment;

  /// No description provided for @addFirstMood.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте свое первое настроение!'**
  String get addFirstMood;

  /// No description provided for @moodChartIntegration.
  ///
  /// In ru, this message translates to:
  /// **'📊 График настроений\n(интеграция с fl_chart)'**
  String get moodChartIntegration;

  /// No description provided for @heatmap.
  ///
  /// In ru, this message translates to:
  /// **'Тепловая карта'**
  String get heatmap;

  /// No description provided for @heatmapDescription.
  ///
  /// In ru, this message translates to:
  /// **'Активность за месяц'**
  String get heatmapDescription;

  /// No description provided for @privacyPolicyText.
  ///
  /// In ru, this message translates to:
  /// **'Ваша конфиденциальность важна для нас. Мы собираем только те данные, которые необходимы для работы приложения. Ваши данные не передаются третьим лицам без вашего согласия.'**
  String get privacyPolicyText;

  /// No description provided for @termsOfUseText.
  ///
  /// In ru, this message translates to:
  /// **'Используя это приложение, вы соглашаетесь с тем, что вы несете ответственность за свой контент и будете использовать приложение в соответствии с законом.'**
  String get termsOfUseText;

  /// No description provided for @changePassword.
  ///
  /// In ru, this message translates to:
  /// **'Смена пароля'**
  String get changePassword;

  /// No description provided for @oldPassword.
  ///
  /// In ru, this message translates to:
  /// **'Старый пароль'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In ru, this message translates to:
  /// **'Новый пароль'**
  String get newPassword;

  /// No description provided for @oldPasswordError.
  ///
  /// In ru, this message translates to:
  /// **'Введите старый пароль'**
  String get oldPasswordError;

  /// No description provided for @newPasswordError.
  ///
  /// In ru, this message translates to:
  /// **'Новый пароль должен быть не менее 6 символов'**
  String get newPasswordError;

  /// No description provided for @confirmPasswordError.
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get confirmPasswordError;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In ru, this message translates to:
  /// **'Пароль успешно изменен'**
  String get passwordChangedSuccess;

  /// No description provided for @forgotPasswordDescription.
  ///
  /// In ru, this message translates to:
  /// **'Введите ваш email для восстановления пароля'**
  String get forgotPasswordDescription;

  /// No description provided for @sendCode.
  ///
  /// In ru, this message translates to:
  /// **'Отправить код'**
  String get sendCode;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сброс пароля'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordDescription.
  ///
  /// In ru, this message translates to:
  /// **'Введите 6-значный код и новый пароль'**
  String get resetPasswordDescription;

  /// No description provided for @resetToken.
  ///
  /// In ru, this message translates to:
  /// **'6-значный код'**
  String get resetToken;

  /// No description provided for @enterResetToken.
  ///
  /// In ru, this message translates to:
  /// **'Введите 6-значный код'**
  String get enterResetToken;

  /// No description provided for @passwordResetSuccess.
  ///
  /// In ru, this message translates to:
  /// **'Пароль успешно сброшен!'**
  String get passwordResetSuccess;

  /// No description provided for @checkEmail.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте вашу почту'**
  String get checkEmail;

  /// No description provided for @invalidTokenCode.
  ///
  /// In ru, this message translates to:
  /// **'Код должен состоять из 6 цифр'**
  String get invalidTokenCode;

  /// No description provided for @invalidCredentials.
  ///
  /// In ru, this message translates to:
  /// **'Неверный email или пароль'**
  String get invalidCredentials;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
