import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/gradient_button.dart';
import '../../../config/colors.dart';
import '../auth/login_screen_new.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

/// Экран профиля с современным дизайном
class ProfileScreenNew extends StatelessWidget {
  const ProfileScreenNew({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final settingsProvider = context.watch<SettingsProvider>();
    final user = authProvider.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: CustomScrollView(
        slivers: [
          // Header с градиентом
          SliverToBoxAdapter(
            child: _buildHeader(context, user?.name ?? l10n.user, user?.email ?? '', l10n),
          ),

          // Настройки
          SliverToBoxAdapter(
            child: _buildSettingsSection(context, settingsProvider, l10n),
          ),

          // Данные
          SliverToBoxAdapter(
            child: _buildDataSection(context, l10n),
          ),

          // О приложении
          SliverToBoxAdapter(
            child: _buildAboutSection(context, l10n),
          ),

          // Кнопка выхода
          SliverToBoxAdapter(
            child: _buildLogoutButton(context, authProvider, l10n),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: Responsive.h(100)),
          ),
        ],
      ),
    );
  }

  /// Header с аватаром и информацией
  Widget _buildHeader(BuildContext context, String name, String email, AppLocalizations l10n) {
    return FadeInDown(
      child: Container(
        padding: EdgeInsets.fromLTRB(
          Responsive.w(16),
          Responsive.h(60),
          Responsive.w(16),
          Responsive.h(32),
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.primaryGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // Аватар с градиентной обводкой
            Container(
              padding: EdgeInsets.all(Responsive.w(4)),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: AppColors.secondaryGradient,
                ),
              ),
              child: Container(
                width: Responsive.w(100),
                height: Responsive.w(100),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : 'U',
                    style: GoogleFonts.poppins(
                      fontSize: Responsive.sp(48),
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryGradient.first,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(24),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              email,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(14),
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => context.push('/profile/edit'),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(20),
                  vertical: Responsive.h(10),
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.edit, size: 16, color: Colors.white),
                    const SizedBox(width: 8),
                    Text(
                      l10n.editProfile,
                      style: GoogleFonts.poppins(
                        fontSize: Responsive.sp(12),
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Секция настроек
  Widget _buildSettingsSection(
    BuildContext context,
    SettingsProvider settingsProvider,
    AppLocalizations l10n,
  ) {
    return Padding(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 200),
            child: Text(
              l10n.settings,
              style: GoogleFonts.poppins(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: Responsive.h(16)),
          
          // Язык
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: _SettingsTile(
              icon: Icons.language,
              title: l10n.language,
              subtitle: settingsProvider.locale.languageCode == 'ru' ? l10n.russian : l10n.kazakh,
              gradient: AppColors.primaryGradient,
              onTap: () => _showLanguageDialog(context, settingsProvider, l10n),
            ),
          ),
          
          // Тема
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: _SettingsTile(
              icon: Icons.dark_mode,
              title: l10n.theme,
              subtitle: _getThemeName(settingsProvider.themeMode, l10n),
              gradient: AppColors.successGradient,
              onTap: () => _showThemeDialog(context, settingsProvider, l10n),
            ),
          ),
          
          // Уведомления
          FadeInUp(
            delay: const Duration(milliseconds: 500),
            child: _SettingsTile(
              icon: Icons.notifications,
              title: l10n.notifications,
              subtitle: l10n.dailyReminders,
              gradient: AppColors.warningGradient,
              trailing: Switch(
                value: true,
                onChanged: (value) {
                  // Toggle notifications
                },
                activeColor: AppColors.warningGradient.first,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Секция данных
  Widget _buildDataSection(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 600),
            child: Text(
              l10n.data,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          // Экспорт данных
          FadeInUp(
            delay: const Duration(milliseconds: 700),
            child: _SettingsTile(
              icon: Icons.download,
              title: l10n.exportData,
              subtitle: l10n.downloadPdf,
              gradient: AppColors.secondaryGradient,
              onTap: () {
                // Export data
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.exportingData)),
                );
              },
            ),
          ),
          
          // Резервная копия
          FadeInUp(
            delay: const Duration(milliseconds: 800),
            child: _SettingsTile(
              icon: Icons.backup,
              title: l10n.backup,
              subtitle: l10n.saveToCloud,
              gradient: AppColors.exerciseGradient,
              onTap: () {
                // Backup
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.creatingBackup)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Секция "О приложении"
  Widget _buildAboutSection(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: EdgeInsets.all(Responsive.w(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            delay: const Duration(milliseconds: 900),
            child: Text(
              l10n.aboutApp,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          
          FadeInUp(
            delay: const Duration(milliseconds: 1000),
            child: _SettingsTile(
              icon: Icons.info,
              title: l10n.aboutApp,
              subtitle: '${l10n.appVersion} 1.0.0',
              gradient: AppColors.primaryGradient,
              onTap: () {
                _showAboutDialog(context, l10n);
              },
            ),
          ),
          
          FadeInUp(
            delay: const Duration(milliseconds: 1100),
            child: _SettingsTile(
              icon: Icons.privacy_tip,
              title: l10n.privacyPolicy,
              gradient: AppColors.successGradient,
              onTap: () => context.push('/profile/privacy'),
            ),
          ),
          
          FadeInUp(
            delay: const Duration(milliseconds: 1200),
            child: _SettingsTile(
              icon: Icons.gavel,
              title: l10n.termsOfUse,
              gradient: AppColors.warningGradient,
              onTap: () => context.push('/profile/terms'),
            ),
          ),
        ],
      ),
    );
  }

  /// Кнопка выхода
  Widget _buildLogoutButton(BuildContext context, AuthProvider authProvider, AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 1300),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: GradientButton(
          text: l10n.logout,
          icon: Icons.logout,
          gradient: AppColors.dangerGradient,
          onPressed: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: Text(
                  l10n.logout,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
                content: Text(
                  l10n.confirmLogout,
                  style: GoogleFonts.poppins(),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(l10n.cancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(l10n.logout),
                  ),
                ],
              ),
            );

            if (confirm == true) {
              await authProvider.logout();
              if (context.mounted) {
                context.go('/login');
              }
            }
          },
        ),
      ),
    );
  }

  /// Диалог выбора темы
  void _showThemeDialog(BuildContext context, SettingsProvider settingsProvider, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.theme,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.light),
              leading: Radio<ThemeMode>(
                value: ThemeMode.light,
                groupValue: settingsProvider.themeMode,
                onChanged: (value) {
                  if (value != null) {
                    settingsProvider.changeTheme(value);
                    Navigator.pop(context);
                  }
                },
              ),
            ),
            ListTile(
              title: Text(l10n.dark),
              leading: Radio<ThemeMode>(
                value: ThemeMode.dark,
                groupValue: settingsProvider.themeMode,
                onChanged: (value) {
                  if (value != null) {
                    settingsProvider.changeTheme(value);
                    Navigator.pop(context);
                  }
                },
              ),
            ),
            ListTile(
              title: Text(l10n.system),
              leading: Radio<ThemeMode>(
                value: ThemeMode.system,
                groupValue: settingsProvider.themeMode,
                onChanged: (value) {
                  if (value != null) {
                    settingsProvider.changeTheme(value);
                    Navigator.pop(context);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getThemeName(ThemeMode mode, AppLocalizations l10n) {
    switch (mode) {
      case ThemeMode.light:
        return l10n.light;
      case ThemeMode.dark:
        return l10n.dark;
      case ThemeMode.system:
        return l10n.system;
    }
  }

  /// Диалог выбора языка
  void _showLanguageDialog(BuildContext context, SettingsProvider settingsProvider, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.selectLanguage,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.russian),
              leading: Radio<String>(
                value: 'ru',
                groupValue: settingsProvider.locale.languageCode,
                onChanged: (value) {
                  if (value != null) {
                    settingsProvider.changeLanguage(value);
                    Navigator.pop(context);
                  }
                },
              ),
            ),
            ListTile(
              title: Text(l10n.kazakh),
              leading: Radio<String>(
                value: 'kk',
                groupValue: settingsProvider.locale.languageCode,
                onChanged: (value) {
                  if (value != null) {
                    settingsProvider.changeLanguage(value);
                    Navigator.pop(context);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Диалог "О приложении"
  void _showAboutDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.appTitle,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${l10n.appVersion}: 1.0.0',
              style: GoogleFonts.poppins(),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.appDescriptionFull,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              '© 2024 MoodTracker',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }
}

/// Виджет элемента настроек
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final List<Color> gradient;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsTile({
    Key? key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.gradient,
    this.onTap,
    this.trailing,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: Responsive.w(48),
            height: Responsive.w(48),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: Responsive.w(24)),
          ),
          SizedBox(width: Responsive.w(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: Responsive.sp(16),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: Responsive.h(2)),
                  Text(
                    subtitle!,
                    style: GoogleFonts.poppins(
                      fontSize: Responsive.sp(12),
                      color: Colors.grey,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else if (onTap != null)
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
