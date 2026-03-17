import 'package:flutter/material.dart';

import '../widgets/auth_widgets.dart';
import 'analytics_home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const routeName = '/login';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _hidePassword = true;
  bool _keepSignedIn = true;
  bool _isSigningIn = false;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validateSignInFields() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    String? emailError;
    String? passwordError;

    if (email.isEmpty) {
      emailError = 'Email is required';
    } else {
      final emailRegex = RegExp(
        r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
      );
      if (!emailRegex.hasMatch(email)) {
        emailError = 'Enter a valid email address';
      }
    }

    if (password.isEmpty) {
      passwordError = 'Password is required';
    } else if (password.length < 6) {
      passwordError = 'Password must be at least 6 characters';
    }

    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
    });

    return emailError == null && passwordError == null;
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError
              ? const Color(0xFFC23939)
              : const Color(0xFF2A8A5A),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _handleSignIn() async {
    FocusScope.of(context).unfocus();

    if (!_validateSignInFields()) {
      _showMessage('Please fix the highlighted fields.', isError: true);
      return;
    }

    setState(() {
      _isSigningIn = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) {
      return;
    }

    setState(() {
      _isSigningIn = false;
    });

    Navigator.of(context).pushReplacementNamed(AnalyticsHomePage.routeName);
  }

  void _handleGoogleContinue() {
    _showMessage('Continue with Google tapped (demo).');
  }

  void _handleAppleContinue() {
    _showMessage('Continue with Apple tapped (demo).');
  }

  void _goToSignUp() {
    Navigator.of(context).pushNamed(SignUpPage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Hi There! 👋', style: authHeadingTextStyle),
          const SizedBox(height: 6),
          const Text(
            'Welcome back, Sign in to your account',
            style: authSubtitleTextStyle,
          ),
          const SizedBox(height: 32),
          AuthInputField(
            controller: _emailController,
            hintText: 'Email',
            icon: Icons.alternate_email_rounded,
            keyboardType: TextInputType.emailAddress,
            hasError: _emailError != null,
            onChanged: (_) {
              if (_emailError != null) {
                setState(() {
                  _emailError = null;
                });
              }
            },
          ),
          if (_emailError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _emailError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 16),
          AuthInputField(
            controller: _passwordController,
            hintText: 'Password',
            icon: Icons.lock_outline_rounded,
            obscureText: _hidePassword,
            hasError: _passwordError != null,
            onChanged: (_) {
              if (_passwordError != null) {
                setState(() {
                  _passwordError = null;
                });
              }
            },
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  _hidePassword = !_hidePassword;
                });
              },
              icon: Icon(
                _hidePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: const Color(0xFF8C96B0),
              ),
            ),
          ),
          if (_passwordError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _passwordError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                minimumSize: Size.zero,
                padding: const EdgeInsets.only(top: 8, bottom: 14),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Forgot Password',
                style: TextStyle(
                  color: authPrimaryColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Row(
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: Checkbox(
                  value: _keepSignedIn,
                  onChanged: (value) {
                    setState(() {
                      _keepSignedIn = value ?? false;
                    });
                  },
                  visualDensity: const VisualDensity(
                    horizontal: -4,
                    vertical: -4,
                  ),
                  side: const BorderSide(color: Color(0xFFB6BFD5)),
                  checkColor: Colors.white,
                  activeColor: authPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Keep me signed in',
                style: TextStyle(
                  color: Color(0xFF1F293D),
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isSigningIn ? null : _handleSignIn,
              style: ElevatedButton.styleFrom(
                backgroundColor: authPrimaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: _isSigningIn
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text('Sign In'),
            ),
          ),
          const SizedBox(height: 34),
          const Divider(color: Color(0xFFDCD4ED), thickness: 1),
          const SizedBox(height: 22),
          AuthSocialButton(
            label: 'Continue with Google',
            leading: const GoogleLogoIcon(size: 22),
            onPressed: _handleGoogleContinue,
          ),
          const SizedBox(height: 14),
          AuthSocialButton(
            label: 'Continue with Apple',
            leading: const Icon(Icons.apple, color: Colors.black, size: 25),
            onPressed: _handleAppleContinue,
          ),
          const SizedBox(height: 200),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Don't have account? ",
                  style: TextStyle(
                    color: Color(0xFF7084A0),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  onPressed: _goToSignUp,
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: authPrimaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
