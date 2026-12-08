import 'dart:async';
import 'package:nestora/models/splash_model.dart';


class SplashViewModel {
  final model = const SplashModel();
  Timer? _timer;

  void start(void Function() onDone) => _timer = Timer(model.delay, onDone);
  void dispose() => _timer?.cancel();
}
