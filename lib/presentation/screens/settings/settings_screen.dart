// Экран настроек приложения (язык и тема)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // СЕКЦИЯ: ЯЗЫК
          _buildSectionHeader(
            context,
            icon: Icons.language,
            title: l10n.language,
          ),
          const SizedBox(height: 12),
          _buildLanguageSelector(context, settingsProvider, l10n),
          
          const SizedBox(height: 32),
          
          // СЕКЦИЯ: ТЕМА
          _buildSectionHeader(
            context,
            icon: Icons.palette,
            title: l10n.theme,
          ),
          const SizedBox(height: 12),
          _buildThemeSelector(context, settingsProvider, l10n),
          
          const SizedBox(height: 32),
          
          // Информация о приложении
          _buildAppInfo(context, l10n),
        ],
      ),
    );
  }
  
  // Заголовок секции
  Widget _buildSectionHeader(
    BuildContext context, {
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: Theme.of(context).colorScheme.primary,
          size: 24,
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
  
  // Переключатель языка
  Widget _buildLanguageSelector(
    BuildContext context,
    SettingsProvider provider,
    AppLocalizations l10n,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.language,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            
            // Кнопка выбора русского языка
            _buildLanguageOption(
              context: context,
              flag: '🇷🇺',
              title: l10n.russian,
              subtitle: 'Russian',
              languageCode: 'ru',
              isSelected: provider.languageCode == 'ru',
              onTap: () => provider.changeLanguage('ru'),
            ),
            
            const Divider(height: 24),
            
            // Кнопка выбора казахского языка
            _buildLanguageOption(
              context: context,
              flag: '🇰🇿',
              title: l10n.kazakh,
              subtitle: 'Kazakh',
              languageCode: 'kk',
              isSelected: provider.languageCode == 'kk',
              onTap: () => provider.changeLanguage('kk'),
            ),
          ],
        ),
      ),
    );
  }
  
  // Опция выбора языка
  Widget _buildLanguageOption({
    required BuildContext context,
    required String flag,
    required String title,
    required String subtitle,
    required String languageCode,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text(
              flag,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }
  
  // Переключатель темы
  Widget _buildThemeSelector(
    BuildContext context,
    SettingsProvider provider,
    AppLocalizations l10n,
  ) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.theme,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 16),
            
            // Светлая тема
            _buildThemeOption(
              context: context,
              icon: Icons.light_mode,
              title: l10n.light,
              subtitle: provider.languageCode == 'ru' 
                  ? 'Белый фон' 
                  : 'Ақ фон',
              themeMode: ThemeMode.light,
              isSelected: provider.themeMode == ThemeMode.light,
              onTap: () => provider.changeTheme(ThemeMode.light),
            ),
            
            const Divider(height: 24),
            
            // Темная тема
            _buildThemeOption(
              context: context,
              icon: Icons.dark_mode,
              title: l10n.dark,
              subtitle: provider.languageCode == 'ru' 
                  ? 'Темный фон' 
                  : 'Қараңғы фон',
              themeMode: ThemeMode.dark,
              isSelected: provider.themeMode == ThemeMode.dark,
              onTap: () => provider.changeTheme(ThemeMode.dark),
            ),
            
            const Divider(height: 24),
            
            // Системная тема
            _buildThemeOption(
              context: context,
              icon: Icons.settings_suggest,
              title: l10n.system,
              subtitle: provider.languageCode == 'ru' 
                  ? 'Следовать системе' 
                  : 'Жүйені ұстану',
              themeMode: ThemeMode.system,
              isSelected: provider.themeMode == ThemeMode.system,
              onTap: () => provider.changeTheme(ThemeMode.system),
            ),
          ],
        ),
      ),
    );
  }
  
  // Опция выбора темы
  Widget _buildThemeOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required ThemeMode themeMode,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: Theme.of(context).colorScheme.primary,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }
  
  // Информация о приложении
  Widget _buildAppInfo(BuildContext context, AppLocalizations l10n) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(
              Icons.mood,
              size: 48,
              color: Color(0xFF6C63FF),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.appTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              l10n.appDescription,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Version 1.0.0',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
