class Doodle {
  const Doodle(this.name, this.left, this.top, this.width);
  final String name;
  final double left, top, width;
}

class OnboardingPage {
  const OnboardingPage(this.title, this.doodles, [this.subtitle]);
  final String title;
  final String? subtitle;
  final List<Doodle> doodles;
}

const onboardingPages = [
  OnboardingPage('WELLCOME TO\nBYTE BOUTIQUE', [
    Doodle('spark', 56, 103, 33),
    Doodle('smile_dim', 256, 172, 50),
    Doodle('swirl', 112, 416, 139),
    Doodle('leaf_right', 274, 544, 60),
    Doodle('leaf_left', 28, 626, 86),
  ]),
  OnboardingPage('Let’s Start Journey', [
    Doodle('leaf_top', 59, 115, 59),
    Doodle('smile_small', 301, 121, 50),
  ], 'Smart, Gorgeous & Fashionable\nCollection Explor Now'),
  OnboardingPage('You Have The\nPower To', [
    Doodle('smile_big', 49, 124, 83),
  ], 'There Are Many Beautiful And Attractive\nPlants To Your Room'),
];
