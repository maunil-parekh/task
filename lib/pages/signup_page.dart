import 'package:flutter/material.dart';

import '../widgets/auth_widgets.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  static const routeName = '/signup';

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _hidePassword = true;
  bool _acceptTerms = true;
  bool _isSigningUp = false;

  String? _fullNameError;
  String? _jobTitleError;
  String? _companyError;
  String? _emailError;
  String? _passwordError;
  String? _termsError;

  @override
  void dispose() {
    _fullNameController.dispose();
    _jobTitleController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _validateSignUpFields() {
    final fullName = _fullNameController.text.trim();
    final jobTitle = _jobTitleController.text.trim();
    final company = _companyController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    String? fullNameError;
    String? jobTitleError;
    String? companyError;
    String? emailError;
    String? passwordError;
    String? termsError;

    if (fullName.isEmpty) {
      fullNameError = 'Full name is required';
    }

    if (jobTitle.isEmpty) {
      jobTitleError = 'Job title is required';
    }

    if (company.isEmpty) {
      companyError = 'Company name is required';
    }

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

    if (!_acceptTerms) {
      termsError = 'Please accept Terms & Conditions';
    }

    setState(() {
      _fullNameError = fullNameError;
      _jobTitleError = jobTitleError;
      _companyError = companyError;
      _emailError = emailError;
      _passwordError = passwordError;
      _termsError = termsError;
    });

    return fullNameError == null &&
        jobTitleError == null &&
        companyError == null &&
        emailError == null &&
        passwordError == null &&
        termsError == null;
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

  Future<void> _handleSignUp() async {
    FocusScope.of(context).unfocus();

    if (!_validateSignUpFields()) {
      _showMessage('Please fix the highlighted fields.', isError: true);
      return;
    }

    setState(() {
      _isSigningUp = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) {
      return;
    }

    setState(() {
      _isSigningUp = false;
    });

    _showMessage('Signed up successfully (demo).');
  }

  void _handleGoogleContinue() {
    _showMessage('Continue with Google tapped (demo).');
  }

  void _handleAppleContinue() {
    _showMessage('Continue with Apple tapped (demo).');
  }

  void _goToLogin() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }
    navigator.pushReplacementNamed('/login');
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Hi There! 👋', style: authHeadingTextStyle),
          const SizedBox(height: 6),
          const Text('Become a Part of Tapect', style: authSubtitleTextStyle),
          const SizedBox(height: 32),
          AuthInputField(
            controller: _fullNameController,
            hintText: 'Full Name',
            icon: Icons.person_outline_rounded,
            hasError: _fullNameError != null,
            onChanged: (_) {
              if (_fullNameError != null) {
                setState(() {
                  _fullNameError = null;
                });
              }
            },
          ),
          if (_fullNameError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _fullNameError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 16),
          AuthInputField(
            controller: _jobTitleController,
            hintText: 'Job Title',
            icon: Icons.engineering_outlined,
            hasError: _jobTitleError != null,
            onChanged: (_) {
              if (_jobTitleError != null) {
                setState(() {
                  _jobTitleError = null;
                });
              }
            },
          ),
          if (_jobTitleError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _jobTitleError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 16),
          AuthInputField(
            controller: _companyController,
            hintText: 'Company Name',
            icon: Icons.corporate_fare_outlined,
            hasError: _companyError != null,
            onChanged: (_) {
              if (_companyError != null) {
                setState(() {
                  _companyError = null;
                });
              }
            },
          ),
          if (_companyError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _companyError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: Checkbox(
                  value: _acceptTerms,
                  onChanged: (value) {
                    setState(() {
                      _acceptTerms = value ?? false;
                      if (_acceptTerms) {
                        _termsError = null;
                      }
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
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: Color(0xFF1F293D),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(text: 'I have read and accept the '),
                      TextSpan(
                        text: 'Terms & Conditions',
                        style: TextStyle(
                          color: authPrimaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_termsError != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, left: 4),
              child: Text(
                _termsError!,
                style: const TextStyle(
                  color: Color(0xFFC23939),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isSigningUp ? null : _handleSignUp,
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
              child: _isSigningUp
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text('Sign Up'),
            ),
          ),
          const SizedBox(height: 32),
          const Divider(color: Color(0xFFDCD4ED), thickness: 1),
          const SizedBox(height: 20),
          AuthSocialButton(
            label: 'Continue with Google',
            leading: const GoogleLogoIcon(size: 22),
            onPressed: _handleGoogleContinue,
          ),
          const SizedBox(height: 14),
          AuthSocialButton(
            label: 'Continue with Apple',
            leading: const Icon(Icons.apple, color: Colors.black, size: 24),
            onPressed: _handleAppleContinue,
          ),
          const SizedBox(height: 48),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Already have account? ',
                  style: TextStyle(
                    color: Color(0xFF7084A0),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  onPressed: _goToLogin,
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Login',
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
