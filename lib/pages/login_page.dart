import 'package:flutter/material.dart';
import 'package:nestora/viewmodels/login_viewmodel.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _vm = LoginViewModel();

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  void _show(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  void _submit() {
    final error = _vm.signIn();
    if (error != null) {
      _show(error);
      return;
    }
    Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false);
  }

  Widget _link(String label, String route) => TextButton(
        onPressed: () => Navigator.pushNamed(context, route),
        child: Text(label,
            style: const TextStyle(
                color: AppColors.link, fontWeight: FontWeight.w700)),
      );

  Widget _social(String name, String letter) => IconButton.filled(
        tooltip: 'Continue with $name',
        onPressed: () => _show('$name sign in is coming soon'),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          fixedSize: const Size(56, 56),
        ),
        icon: Text(letter,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: AppBackground(
          child: ListenableBuilder(
            listenable: _vm,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              children: [
                const Text('Sign In',
                    style:
                        TextStyle(fontSize: 48, fontWeight: FontWeight.w700)),
                const SizedBox(height: 96),
                TextField(
                  controller: _vm.email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: 'Email'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _vm.password,
                  obscureText: _vm.obscure,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    suffixIcon: IconButton(
                      onPressed: _vm.togglePassword,
                      icon: Icon(_vm.obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Center(
                    child: PillButton(label: 'Sign In', onPressed: _submit)),
                const SizedBox(height: 24),
                Center(
                    child: _link('Forgot Your Password', '/reset-password')),
                const Center(
                    child:
                        Text('or', style: TextStyle(color: AppColors.muted))),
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
                    const Text('Don’t have an Account',
                        style: TextStyle(color: AppColors.muted)),
                    _link('Sign-up', '/signup'),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
}