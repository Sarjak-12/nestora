import 'package:flutter/material.dart';
import 'package:nestora/viewmodels/splash_viewmodel.dart';
import '../../core/widgets.dart';


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _vm = SplashViewModel();

  @override
  void initState() {
    super.initState();
    _vm.start(() => Navigator.pushReplacementNamed(context, '/onboarding'));
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: AppBackground(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.hotel_rounded, size: 72),
                const SizedBox(height: 16),
                Text(_vm.model.appName,
                    style: const TextStyle(
                        fontSize: 52, fontWeight: FontWeight.w700)),
                Text(_vm.model.tagline, style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
        ),
      );
}
