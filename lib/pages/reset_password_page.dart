import 'package:flutter/material.dart';
import 'package:nestora/models/reset_password_model.dart';
import 'package:nestora/viewmodels/reset_password_viewmodel.dart';
import '../../core/widgets.dart';


class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});
  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _vm = ResetPasswordViewModel();

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  void _show(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _submit() async {
    final wasLastStep = _vm.isDone;
    final message = await _vm.submit();
    if (!mounted) return;
    if (message != null) _show(message);
    if (wasLastStep && message != null && message.startsWith('Demo')) {
      Navigator.pop(context);
    }
  }

  Widget _field(String hint, TextEditingController controller,
          {bool secret = false, TextInputType? keyboard}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextField(
          key: ValueKey(hint),
          controller: controller,
          keyboardType: keyboard,
          obscureText: secret && _vm.hidden,
          decoration: InputDecoration(
            hintText: hint,
            suffixIcon: secret
                ? IconButton(
                    onPressed: _vm.toggleHidden,
                    icon: Icon(_vm.hidden
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined),
                  )
                : null,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _vm,
        builder: (context, _) {
          final step = _vm.model.step;
          final (title, subtitle, button) = switch (step) {
            ResetStep.email => (
                'Forgot Password',
                'Enter your Gmail address to get a code.',
                'Send Code'
              ),
            ResetStep.code => (
                'Enter Code',
                'Enter the 6-digit code for ${_vm.model.email}.',
                'Verify'
              ),
            ResetStep.newPassword => (
                'New Password',
                'Choose a new password.',
                'Save'
              ),
          };
          return PopScope(
            canPop: step == ResetStep.email,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && !_vm.loading) _vm.back();
            },
            child: Scaffold(
              body: AppBackground(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    const Align(
                        alignment: Alignment.centerLeft, child: BackButton()),
                    const SizedBox(height: 80),
                    Text(title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 34, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Text(subtitle, textAlign: TextAlign.center),
                    const SizedBox(height: 48),
                    if (step == ResetStep.email)
                      _field('Email', _vm.email,
                          keyboard: TextInputType.emailAddress),
                    if (step == ResetStep.code) ...[
                      _field('6-digit code', _vm.code,
                          keyboard: TextInputType.number),
                      TextButton(
                        onPressed: () async {
                          final message = await _vm.resend();
                          if (mounted) _show(message);
                        },
                        child: const Text('Resend code'),
                      ),
                    ],
                    if (step == ResetStep.newPassword) ...[
                      _field('New Password', _vm.password, secret: true),
                      _field('Confirm Password', _vm.confirm, secret: true),
                    ],
                    const SizedBox(height: 32),
                    Center(
                      child: PillButton(
                        label: _vm.loading ? 'Please wait…' : button,
                        onPressed: _vm.loading ? null : _submit,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
}