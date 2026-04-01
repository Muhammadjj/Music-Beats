/// OnBoarding Entity - Pure domain model
class OnBoardingEntity {
  const OnBoardingEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.assetPath,
    required this.isLast,
  });
  final int id;
  final String title;
  final String description;
  final String assetPath;
  final bool isLast;

  ///! Sample on-boarding pages
  static List<OnBoardingEntity> samplePages = [
    const OnBoardingEntity(
      id: 1,
      title: 'Welcome to Music Beats',
      description:
          'Discover millions of songs and create your perfect playlist',
      assetPath: 'assets/images/onboarding_1.png',
      isLast: false,
    ),
    const OnBoardingEntity(
      id: 2,
      title: 'Find Your Vibe',
      description: 'Explore curated playlists and personalized recommendations',
      assetPath: 'assets/images/onboarding_2.png',
      isLast: false,
    ),
    const OnBoardingEntity(
      id: 3,
      title: 'Download & Enjoy Offline',
      description: 'Listen to your favorite music anytime, anywhere',
      assetPath: 'assets/images/onboarding_3.png',
      isLast: true,
    ),
  ];
}
