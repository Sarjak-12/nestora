class SplashModel {
  const SplashModel({
    this.appName = 'Nestora',
    this.tagline = 'Find your perfect stay',
    this.delay = const Duration(seconds: 2),
  });
  final String appName;
  final String tagline;
  final Duration delay;
}
