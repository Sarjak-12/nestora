import 'package:flutter/material.dart';
import 'package:nestora/pages/dashboard_page.dart';
import 'package:nestora/pages/login_page.dart';
import 'package:nestora/pages/onboarding_page.dart';
import 'package:nestora/pages/reset_password_page.dart';
import 'package:nestora/pages/signup_page.dart';
import 'package:nestora/pages/splash_page.dart';
import 'core/theme.dart';

class NestoraApp extends StatelessWidget {
  const NestoraApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Nestora',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.dark,
    initialRoute: '/',
    routes: {
      '/': (_) => const SplashPage(),
      '/onboarding': (_) => const OnboardingPage(),
      '/login': (_) => const LoginPage(),
      '/signup': (_) => const SignupPage(),
      '/reset-password': (_) => const ResetPasswordPage(),
      '/dashboard': (_) => const DashboardPage(),
    },
  );
}