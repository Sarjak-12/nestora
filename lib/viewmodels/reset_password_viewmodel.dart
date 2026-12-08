import 'package:flutter/material.dart';
import 'package:nestora/models/reset_password_model.dart';

class ResetPasswordViewModel extends ChangeNotifier {
  final model = ResetPasswordModel();
  final email = TextEditingController();
  final code = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool hidden = true;
  bool loading = false;
  bool _disposed = false;

  void toggleHidden() {
    hidden = !hidden;
    notifyListeners();
  }

  void back() {
    model.step = ResetStep.values[model.step.index - 1];
    code.clear();
    notifyListeners();
  }

  // DEMO ONLY: replace these three methods with calls to your backend.
  Future<void> _sendCode(String email) =>
      Future.delayed(const Duration(seconds: 1));
  Future<bool> _checkCode(String email, String code) async => code == '123456';
  Future<void> _updatePassword(String password) =>
      Future.delayed(const Duration(seconds: 1));

  /// Runs the current step and returns a message to show, if any.
  Future<String?> submit() async {
    if (loading) return null;
    final step = model.step;

    if (step == ResetStep.email) {
      model.email = email.text.trim();
      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(model.email)) {
        return 'Enter a valid email address';
      }
    } else if (step == ResetStep.code) {
      model.code = code.text.trim();
      if (model.code.length != 6) return 'Enter the 6-digit code';
    } else {
      if (password.text.length < 8) return 'Use at least 8 characters';
      if (password.text != confirm.text) return 'Passwords do not match';
    }

    _setLoading(true);
    try {
      if (step == ResetStep.email) {
        await _sendCode(model.email);
        model.step = ResetStep.code;
        return 'Demo mode: use code 123456';
      }
      if (step == ResetStep.code) {
        if (!await _checkCode(model.email, model.code)) {
          return 'That code is incorrect';
        }
        model.step = ResetStep.newPassword;
        return null;
      }
      await _updatePassword(password.text);
      return 'Demo mode: password not actually changed';
    } catch (_) {
      return 'Something went wrong. Try again';
    } finally {
      _setLoading(false);
    }
  }

  Future<String> resend() async {
    await _sendCode(model.email);
    return 'Demo mode: use code 123456';
  }

  bool get isDone => model.step == ResetStep.newPassword;

  void _setLoading(bool value) {
    loading = value;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    email.dispose();
    code.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }
}