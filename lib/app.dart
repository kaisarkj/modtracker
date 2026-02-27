// Главный файл приложения MoodTracker
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart'; // Автогенерированная локализация
import 'config/theme.dart';
import 'config/routes.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/mood_provider.dart';
import 'presentation/providers/statistics_provider.dart';
import 'presentation/providers/reminder_provider.dart';
import 'presentation/providers/settings_provider.dart'; // Новый провайдер для настроек
import 'config/responsive.dart';

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..init()),
        ChangeNotifierProvider(create: (_) => MoodProvider()),
        ChangeNotifierProvider(create: (_) => StatisticsProvider()),
        ChangeNotifierProvider(create: (_) => ReminderProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()), // Новый провайдер
      ],
      child: Builder(
        builder: (context) {
          Responsive().init(context);
          return Consumer<SettingsProvider>(
            builder: (context, settingsProvider, child) {
              return MaterialApp.router(
                title: 'MoodTracker',
                debugShowCheckedModeBanner: false,
                
                // Тема приложения
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: settingsProvider.themeMode,

                // Локализация
                locale: settingsProvider.locale,
                supportedLocales: const [
                  Locale('ru', ''), // Русский
                  Locale('kk', ''), // Казахский
                ],
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],

                // Маршрутизация
                routerConfig: AppRouter.router,
              );
            },
          );
        },
      ),
    );
  }
}
