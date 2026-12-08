import 'package:flutter/material.dart';
import 'package:nestora/viewmodels/signup_view_model.dart';

import '../../core/theme.dart';
import '../../core/widgets.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _vm = SignupViewModel();

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  void _show(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  void _submit() {
    final error = _vm.signUp();
    if (error != null) return _show(error);
    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false);
  }

  Widget _field(
    TextEditingController controller,
    String hint, {
    bool? hidden,
    VoidCallback? toggle,
    TextInputType? keyboard,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextField(
      controller: controller,
      keyboardType: keyboard,
      obscureText: hidden ?? false,
      decoration: InputDecoration(
        hintText: hint,
        suffixIcon: toggle == null
            ? null
            : IconButton(
                onPressed: toggle,
                icon: Icon(
                  hidden!
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
      ),
    ),
  );

  Widget _link(String label, VoidCallback onTap) => TextButton(
    onPressed: onTap,
    child: Text(
      label,
      style: const TextStyle(
        color: AppColors.link,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _social(String name, String letter) => IconButton.filled(
    tooltip: 'Continue with $name',
    onPressed: () => _show('$name sign up is coming soon'),
    style: IconButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      fixedSize: const Size(56, 56),
    ),
    icon: Text(
      letter,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    body: AppBackground(
      child: ListenableBuilder(
        listenable: _vm,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          children: [
            const Text(
              'Sign Up',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 56),
            _field(_vm.name, 'Name'),
            _field(_vm.email, 'Email', keyboard: TextInputType.emailAddress),
            _field(
              _vm.password,
              'Password',
              hidden: _vm.hidePassword,
              toggle: _vm.togglePassword,
            ),
            _field(
              _vm.confirm,
              'Confirm Password',
              hidden: _vm.hideConfirm,
              toggle: _vm.toggleConfirm,
            ),
            Row(
              children: [
                Checkbox(value: _vm.agreed, onChanged: _vm.setAgreed),
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text('I read and agree to'),
                      _link(
                        'Terms and Conditions',
                        () => _show('Terms are coming soon'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Center(
              child: PillButton(label: 'Sign Up', onPressed: _submit),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text('or', style: TextStyle(color: AppColors.muted)),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _social('Google', 'G'),
                const SizedBox(width: 40),
                _social('Twitter', 'X'),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Already have an Account',
                  style: TextStyle(color: AppColors.muted),
                ),
                _link('Sign-in', () => Navigator.pop(context)),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
