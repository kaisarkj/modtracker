// Конфигурация маршрутизации приложения с использованием GoRouter
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../presentation/screens/auth/login_screen_new.dart';
import '../presentation/screens/auth/register_screen_new.dart';
import '../presentation/screens/main_screen.dart';
import '../presentation/providers/auth_provider.dart';

import '../presentation/screens/profile/edit_profile_screen.dart';
import '../presentation/screens/profile/privacy_policy_screen.dart';
import '../presentation/screens/profile/terms_of_use_screen.dart';
import '../presentation/screens/mood/add_mood_screen_new.dart';
import '../presentation/screens/auth/forgot_password_screen.dart';
import '../presentation/screens/auth/reset_password_screen.dart';
import '../presentation/screens/journal/journal_screen.dart';

class AppRouter {
  static GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authProvider = context.read<AuthProvider>();
      final loggingIn = state.matchedLocation == '/login' || 
                        state.matchedLocation == '/register' ||
                        state.matchedLocation == '/forgot-password' ||
                        state.matchedLocation == '/reset-password';
      
      if (!authProvider.isAuthenticated) {
        return loggingIn ? null : '/login';
      }
      
      if (loggingIn) {
        return '/';
      }
      
      return null;
    },
    routes: [
      // Главный экран (Shell)
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const MainScreen(),
      ),

      // Аутентификация
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreenNew(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreenNew(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        name: 'reset-password',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return ResetPasswordScreen(extra: extra);
        },
      ),
      
      // Дополнительные экраны (настроение, статистика и т.д.)
      GoRoute(
        path: '/add-mood',
        name: 'add-mood',
        builder: (context, state) => const AddMoodScreenNew(),
      ),
      GoRoute(
        path: '/journal',
        name: 'journal',
        builder: (context, state) => const JournalScreen(),
      ),
      
      // Профиль и настройки
      GoRoute(
        path: '/profile/edit',
        name: 'edit-profile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: '/profile/privacy',
        name: 'privacy-policy',
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: '/profile/terms',
        name: 'terms-of-use',
        builder: (context, state) => const TermsOfUseScreen(),
      ),
    ],

    // Обработка ошибок навигации
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Ошибка')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Страница не найдена',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('На главную'),
            ),
          ],
        ),
      ),
    ),
  );
}
