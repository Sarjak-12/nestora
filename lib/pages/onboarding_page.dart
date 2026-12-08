import 'package:flutter/material.dart';
import 'package:nestora/viewmodels/onboarding_viewmodel.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';


class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _vm = OnboardingViewModel();

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  void _finish() => Navigator.pushReplacementNamed(context, '/login');

  @override
  Widget build(BuildContext context) => Scaffold(
        body: AppBackground(
          child: ListenableBuilder(
            listenable: _vm,
            builder: (context, _) => Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _finish,
                    child: const Text('Skip',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _vm.controller,
                    onPageChanged: _vm.onPageChanged,
                    itemCount: _vm.pages.length,
                    itemBuilder: (_, i) {
                      final page = _vm.pages[i];
                      return Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(page.icon, size: 56),
                            const SizedBox(height: 20),
                            Text(page.title,
                                style: const TextStyle(
                                    fontSize: 40, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 12),
                            Text(page.description,
                                style: const TextStyle(
                                    fontSize: 17, color: AppColors.muted)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _vm.pages.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.all(4),
                      width: i == _vm.index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _vm.index ? Colors.white : Colors.white38,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                PillButton(
                  label: _vm.isLast ? 'Get Started' : 'Next',
                  onPressed: _vm.isLast ? _finish : _vm.next,
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      );
}
