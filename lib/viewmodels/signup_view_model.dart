import 'package:flutter/material.dart';
import 'package:nestora/models/signup_model.dart';

class SignupViewModel extends ChangeNotifier {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool hidePassword = true;
  bool hideConfirm = true;
  bool agreed = false;

  void togglePassword() {
    hidePassword = !hidePassword;
    notifyListeners();
  }

  void toggleConfirm() {
    hideConfirm = !hideConfirm;
    notifyListeners();
  }

  void setAgreed(bool? value) {
    agreed = value ?? false;
    notifyListeners();
  }

  /// Returns an error, or null on success. Add real registration here.
  String? signUp() {
    final data = SignupModel(
      name: name.text.trim(),
      email: email.text.trim(),
      password: password.text,
    );
    if (data.name.isEmpty) return 'Enter your name';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(data.email)) {
      return 'Enter a valid email address';
    }
    if (data.password.length < 8) return 'Use at least 8 characters';
    if (data.password != confirm.text) return 'Passwords do not match';
    if (!agreed) return 'Accept the Terms and Conditions to continue';
    return null;
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }
}
