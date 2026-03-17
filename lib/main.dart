import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/analytics_home_page.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'widgets/auth_widgets.dart';

void main() {
  runApp(const LoginApp());
}

class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: authPrimaryColor),
        useMaterial3: true,
        scaffoldBackgroundColor: authBackgroundColor,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      initialRoute: LoginPage.routeName,
      routes: {
        LoginPage.routeName: (context) => const LoginPage(),
        SignUpPage.routeName: (context) => const SignUpPage(),
        AnalyticsHomePage.routeName: (context) => const AnalyticsHomePage(),
      },
    );
  }
}
