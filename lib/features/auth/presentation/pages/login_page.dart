import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/utils/haptic_feedback_utils.dart';

/// Login screen for user authentication
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String _selectedLanguage = 'En';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _updateStatusBar(Brightness brightness) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness == Brightness.light
            ? Brightness.dark
            : Brightness.light,
        statusBarBrightness: brightness == Brightness.light
            ? Brightness.light
            : Brightness.dark,
      ),
    );
  }

  void _handleLogin() {
    HapticFeedbackUtils.heavyImpact();
    // TODO: Implement login logic
    // For now, navigate to home
    context.go(AppRouter.home);
  }

  void _handleGoogleSignIn() {
    HapticFeedbackUtils.heavyImpact();
    // TODO: Implement Google sign-in logic
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final isLightMode = brightness == Brightness.light;
    final colorScheme = CupertinoAppColors.getScheme(brightness);

    _updateStatusBar(brightness);

    return CupertinoPageScaffold(
      backgroundColor: isLightMode
          ? const Color(0xFFF8F6F7)
          : const Color(0xFF211117),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Top Bar with Language Toggle
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        HapticFeedbackUtils.selectionClick();
                        // TODO: Show language selection dialog
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isLightMode
                              ? CupertinoColors.white
                              : const Color(0xFF2C1B22),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isLightMode
                                ? const Color(0xFFE5E5EA)
                                : const Color(0xFF38383A),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.globe,
                              size: 18,
                              color: CupertinoAppColors.secondaryPink,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _selectedLanguage,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: isLightMode
                                    ? const Color(0xFF374151)
                                    : const Color(0xFFE5E7EB),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              CupertinoIcons.chevron_down,
                              size: 14,
                              color: isLightMode
                                  ? const Color(0xFF9CA3AF)
                                  : const Color(0xFF6B7280),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Illustration Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/login_illustration.png',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            CupertinoAppColors.primaryPurple.withOpacity(0.2),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Headings
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Okaeri!',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: isLightMode
                                ? CupertinoAppColors.primaryPurple
                                : CupertinoAppColors.secondaryPink,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minSize: 0,
                          onPressed: () {
                            HapticFeedbackUtils.selectionClick();
                            _showOkaeriMeaning(context, isLightMode);
                          },
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  (isLightMode
                                          ? CupertinoAppColors.primaryPurple
                                          : CupertinoAppColors.secondaryPink)
                                      .withOpacity(0.1),
                            ),
                            child: Icon(
                              CupertinoIcons.info,
                              size: 14,
                              color: isLightMode
                                  ? CupertinoAppColors.primaryPurple
                                  : CupertinoAppColors.secondaryPink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Log in to continue your JLPT journey',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isLightMode
                            ? const Color(0xFF4B5563)
                            : const Color(0xFFD1D5DB),
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Login Form
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Email/Phone Input
                    _buildTextField(
                      controller: _emailController,
                      placeholder: 'Email or Phone Number',
                      icon: CupertinoIcons.mail,
                      keyboardType: TextInputType.emailAddress,
                      isLightMode: isLightMode,
                      colorScheme: colorScheme,
                    ),

                    const SizedBox(height: 20),

                    // Password Input
                    _buildPasswordField(
                      controller: _passwordController,
                      placeholder: 'Password',
                      isLightMode: isLightMode,
                      colorScheme: colorScheme,
                    ),

                    const SizedBox(height: 12),

                    // Forgot Password Link
                    Align(
                      alignment: Alignment.centerRight,
                      child: CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          HapticFeedbackUtils.selectionClick();
                          // TODO: Navigate to forgot password screen
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: CupertinoAppColors.secondaryPink,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Main Login Button
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: _handleLogin,
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              CupertinoAppColors.secondaryPink,
                              CupertinoAppColors.primaryPurple,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: CupertinoAppColors.secondaryPink
                                  .withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Log In',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: CupertinoColors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              CupertinoIcons.arrow_right,
                              color: CupertinoColors.white,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Divider
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: isLightMode
                                ? const Color(0xFFE5E7EB)
                                : const Color(0xFF374151),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            'Or continue with',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: isLightMode
                                  ? const Color(0xFF9CA3AF)
                                  : const Color(0xFF6B7280),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            color: isLightMode
                                ? const Color(0xFFE5E7EB)
                                : const Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Google Sign-In Button
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: _handleGoogleSignIn,
                      child: Container(
                        height: 56,
                        decoration: BoxDecoration(
                          color: isLightMode
                              ? CupertinoColors.white
                              : const Color(0xFF2C1B22),
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: isLightMode
                                ? const Color(0xFFE5E7EB)
                                : const Color(0xFF374151),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Google Icon
                            _buildGoogleIcon(),
                            const SizedBox(width: 12),
                            Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isLightMode
                                    ? const Color(0xFF374151)
                                    : CupertinoColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Footer - Sign Up Link
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(
                        fontSize: 14,
                        color: isLightMode
                            ? const Color(0xFF4B5563)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        HapticFeedbackUtils.selectionClick();
                        // TODO: Navigate to sign up screen
                      },
                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isLightMode
                              ? CupertinoAppColors.primaryPurple
                              : CupertinoAppColors.secondaryPink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
    required bool isLightMode,
    required CupertinoColorScheme colorScheme,
    TextInputType? keyboardType,
  }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isLightMode ? CupertinoColors.white : const Color(0xFF2C1B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLightMode
              ? const Color(0xFFE5E7EB)
              : const Color(0xFF374151),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        keyboardType: keyboardType,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        placeholderStyle: TextStyle(
          color: isLightMode
              ? const Color(0xFF9CA3AF)
              : const Color(0xFF6B7280),
          fontSize: 16,
        ),
        style: TextStyle(
          color: isLightMode ? const Color(0xFF111827) : CupertinoColors.white,
          fontSize: 16,
        ),
        decoration: const BoxDecoration(),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(CupertinoIcons.mail, size: 20, color: Color(0xFF9CA3AF)),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String placeholder,
    required bool isLightMode,
    required CupertinoColorScheme colorScheme,
  }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isLightMode ? CupertinoColors.white : const Color(0xFF2C1B22),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLightMode
              ? const Color(0xFFE5E7EB)
              : const Color(0xFF374151),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        obscureText: _obscurePassword,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        placeholderStyle: TextStyle(
          color: isLightMode
              ? const Color(0xFF9CA3AF)
              : const Color(0xFF6B7280),
          fontSize: 16,
        ),
        style: TextStyle(
          color: isLightMode ? const Color(0xFF111827) : CupertinoColors.white,
          fontSize: 16,
        ),
        decoration: const BoxDecoration(),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Icon(CupertinoIcons.lock, size: 20, color: Color(0xFF9CA3AF)),
        ),
        suffix: CupertinoButton(
          padding: const EdgeInsets.only(right: 16),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
            HapticFeedbackUtils.selectionClick();
          },
          child: Icon(
            _obscurePassword ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
            size: 20,
            color: const Color(0xFF9CA3AF),
          ),
        ),
      ),
    );
  }

  void _showOkaeriMeaning(BuildContext context, bool isLightMode) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'おかえり',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: CupertinoAppColors.primaryPurple,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '(Okaeri)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isLightMode
                    ? const Color(0xFF111827)
                    : CupertinoColors.white,
              ),
            ),
          ],
        ),
        content: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Meaning: "Welcome back" or "You\'re back"',
                style: TextStyle(
                  fontSize: 16,
                  color: isLightMode
                      ? const Color(0xFF4B5563)
                      : const Color(0xFFD1D5DB),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'A warm Japanese greeting used when someone returns home or comes back to a place.',
                style: TextStyle(
                  fontSize: 14,
                  color: isLightMode
                      ? const Color(0xFF6B7280)
                      : const Color(0xFF9CA3AF),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'Got it',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: CupertinoAppColors.primaryPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoogleIcon() {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          // Blue section
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFF4285F4),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(2)),
              ),
            ),
          ),
          // Green section
          Positioned(
            left: 0,
            bottom: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFF34A853),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(2)),
              ),
            ),
          ),
          // Yellow section
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFFBBC05),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(2),
                ),
              ),
            ),
          ),
          // Red section
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFEA4335),
                borderRadius: BorderRadius.only(topRight: Radius.circular(2)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
