import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/glassmorphism_card.dart';
import '../../../config/colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../config/responsive.dart';

/// Современный экран регистрации с использованием Glassmorphism и градиентов
class RegisterScreenNew extends StatefulWidget {
  const RegisterScreenNew({Key? key}) : super(key: key);

  @override
  State<RegisterScreenNew> createState() => _RegisterScreenNewState();
}

class _RegisterScreenNewState extends State<RegisterScreenNew> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final authProvider = context.read<AuthProvider>();
      final success = await authProvider.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (mounted && success) {
        context.go('/');
      } else if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.error ?? l10n.registrationError),
            backgroundColor: AppColors.dangerGradient.first,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.registrationError}: $e'),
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
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                SizedBox(height: Responsive.h(20)),
                
                // Заголовок
                _buildHeader(l10n),
                
                SizedBox(height: Responsive.h(40)),
                
                // Форма регистрации
                _buildRegisterForm(l10n),
                
                SizedBox(height: Responsive.h(40)),
                
                // Кнопка регистрации
                _buildRegisterButton(l10n),
                
                SizedBox(height: Responsive.h(32)),
                
                // Ссылка на вход
                _buildLoginLink(l10n),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.createAccount,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(32),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: Responsive.h(8)),
          Text(
            l10n.startTracking,
            style: GoogleFonts.poppins(
              fontSize: Responsive.sp(16),
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterForm(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 200),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Поле Имя
            _buildTextField(
              controller: _nameController,
              hint: l10n.name,
              icon: Icons.person_outlined,
              validator: (value) => value == null || value.isEmpty ? l10n.nameError : null,
            ),
            SizedBox(height: Responsive.h(16)),
            
            // Поле Email
            _buildTextField(
              controller: _emailController,
              hint: l10n.email,
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) return l10n.emailError;
                if (!value.contains('@')) return l10n.invalidEmail;
                return null;
              },
            ),
            SizedBox(height: Responsive.h(16)),
            
            // Поле Пароль
            _buildTextField(
              controller: _passwordController,
              hint: l10n.password,
              icon: Icons.lock_outline,
              obscureText: !_isPasswordVisible,
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white70,
                ),
                onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
              ),
              validator: (value) => value != null && value.length < 6 ? l10n.passwordLengthError : null,
            ),
            const SizedBox(height: 16),
            
            // Подтверждение пароля
            _buildTextField(
              controller: _confirmPasswordController,
              hint: l10n.confirmPassword,
              icon: Icons.lock_clock_outlined,
              obscureText: !_isConfirmPasswordVisible,
              suffixIcon: IconButton(
                icon: Icon(
                  _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white70,
                ),
                onPressed: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return l10n.confirmPassword;
                if (value != _passwordController.text) return l10n.passwordMismatch;
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return GlassmorphismCard(
      padding: const EdgeInsets.all(4),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
          prefixIcon: Icon(icon, color: Colors.white),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(Responsive.w(16)),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildRegisterButton(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 400),
      child: GradientButton(
        text: l10n.register,
        onPressed: _register,
        gradient: AppColors.secondaryGradient,
        isLoading: _isLoading,
        width: double.infinity,
      ),
    );
  }

  Widget _buildLoginLink(AppLocalizations l10n) {
    return FadeInUp(
      delay: const Duration(milliseconds: 600),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${l10n.alreadyHaveAccount} ',
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            TextButton(
              onPressed: () => context.pop(),
              child: Text(
                l10n.login,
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
