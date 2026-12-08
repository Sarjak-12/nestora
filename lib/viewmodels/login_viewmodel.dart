import 'package:flutter/material.dart';
import 'package:nestora/models/login_model.dart';


class LoginViewModel extends ChangeNotifier {
  final email = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  void togglePassword() {
    obscure = !obscure;
    notifyListeners();
  }

  /// Returns an error, or null on success. Add real auth here.
  String? signIn() {
    final data =
        LoginModel(email: email.text.trim(), password: password.text);
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(data.email)) {
      return 'Enter a valid email address';
    }
    if (data.password.isEmpty) return 'Enter your password';
    return null;
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}