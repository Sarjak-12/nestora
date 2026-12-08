import 'package:flutter/material.dart';
import 'package:nestora/models/onboarding_model.dart';


class OnboardingViewModel extends ChangeNotifier {
  final pages = const [
    OnboardingModel(Icons.search_rounded, 'Discover hotels',
        'Search stays by city, dates and budget.'),
    OnboardingModel(Icons.compare_arrows_rounded, 'Compare with ease',
        'See prices, photos and amenities side by side.'),
    OnboardingModel(Icons.event_available_rounded, 'Plan your stay',
        'Pick the room that suits your trip.'),
  ];
  final controller = PageController();
  int index = 0;

  bool get isLast => index == pages.length - 1;

  void onPageChanged(int value) {
    index = value;
    notifyListeners();
  }

  void next() => controller.nextPage(
      duration: const Duration(milliseconds: 300), curve: Curves.easeOut);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
