import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

/// Минималистичный экран входа с современным дизайном
class LoginScreenNew extends StatefulWidget {
  const LoginScreenNew({Key? key}) : super(key: key);

  @override
  State<LoginScreenNew> createState() => _LoginScreenNewState();
}

class _LoginScreenNewState extends State<LoginScreenNew> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authProvider = context.read<AuthProvider>();
      await authProvider.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted && authProvider.isAuthenticated) {
        // GoRouter handles the rest via redirect
        context.go('/');
      } else if (mounted) {
        // Handle failed login
        final l10n = AppLocalizations.of(context)!;
        String errorMessage = l10n.loginError;
        
        if (authProvider.error != null) {
          if (authProvider.error!.contains('401')) {
            errorMessage = l10n.invalidCredentials;
          } else {
            errorMessage = authProvider.error!;
          }
        }
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: AppColors.dangerGradient.first,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.loginError}: $e'),
            backgroundColor: AppColors.dangerGradient.first,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.heroGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(Responsive.w(24)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Тіл ауыстыру батырмасы
                Align(
                  alignment: Alignment.centerRight,
                  child: Consumer<SettingsProvider>(
                    builder: (context, settings, child) {
                      return TextButton.icon(
                        onPressed: () => settings.toggleLanguage(),
                        icon: const Icon(Icons.language, color: Colors.white70, size: 20),
                        label: Text(
                          settings.languageCode == 'ru' ? 'RU' : 'KK',
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          backgroundColor: Colors.white.withOpacity(0.1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                SizedBox(height: Responsive.h(20)),
                
                // Логотип и заголовок
                _buildHeader(l10n),
                
                SizedBox(height: Responsive.h(60)),
                
                // Форма входа
                _buildLoginForm(l10n),
                
                SizedBox(height: Responsive.h(24)),
                
                // Забыли пароль
                _buildForgotPassword(l10n),
                
                SizedBox(height: Responsive.h(32)),
                
                // Кнопка входа
                _buildLoginButton(l10n),
                
                SizedBox(height: Responsive.h(32)),
                
                // Ссылка на регистрацию
                _buildRegisterLink(l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Header с логотипом
  Widget _buildHeader(AppLocalizations l10n) {
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Логотип
          Container(
            width: Responsive.w(80),
            height: Responsive.w(80),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: Offset(0, Responsive.h(10)),
                ),
              ],
            ),
            child: Center(
              child: Text(
                '😊',
                style: TextStyle(fontSize: Responsive.sp(40)),
              ),
            ),
          ),
          SizedBox(height: Responsive.h(24)),
          Text(
            'MoodTracker',
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(36),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          Text(
            l10n.trackEmotions,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(16),
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  /// Форма входа
  Widget _buildLoginForm(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Email поле
            GlassmorphismCard(
              padding: const EdgeInsets.all(4),
              child: TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: l10n.email,
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                  prefixIcon: const Icon(Icons.email_outlined, color: Colors.white),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.emailError;
                  }
                  if (!value.contains('@')) {
                    return l10n.invalidEmail;
                  }
                  return null;
                },
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Password поле
            GlassmorphismCard(
              padding: const EdgeInsets.all(4),
              child: TextFormField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: l10n.password,
                  hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                  prefixIcon: const Icon(Icons.lock_outline, color: Colors.white),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      setState(() => _isPasswordVisible = !_isPasswordVisible);
                    },
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.passwordError;
                  }
                  if (value.length < 6) {
                    return l10n.passwordLengthError;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Забыли пароль
  Widget _buildForgotPassword(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 300),
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () {
            context.push('/forgot-password');
          },
          child: Text(
            l10n.forgotPassword,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  /// Кнопка входа
  Widget _buildLoginButton(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
      child: GradientButton(
        text: l10n.login,
        onPressed: _login,
        gradient: AppColors.secondaryGradient,
        isLoading: _isLoading,
        width: double.infinity,
      ),
    );
  }

  /// Ссылка на регистрацию
  Widget _buildRegisterLink(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 700),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${l10n.noAccount} ',
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            TextButton(
              onPressed: () {
                context.push('/register');
              },
              child: Text(
                l10n.register,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
