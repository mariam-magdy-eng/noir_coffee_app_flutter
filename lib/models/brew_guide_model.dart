class BrewGuide {
  final String imageAsset;
  final List<String> steps;

  const BrewGuide({required this.imageAsset, required this.steps});

  static const List<BrewGuide> guides = [
    BrewGuide(
      imageAsset: 'assets/images/brew_guides/v60PourOver.png',
      steps: [
        'Rinse paper filter and bloom grounds with 40ml water at 93°C.',
        'Pour in slow concentric spirals to 180ml, keeping the bed level.',
        'Finish pouring to 300ml and swirl gently for a clean drawdown.',
      ],
    ),
    BrewGuide(
      imageAsset: 'assets/images/brew_guides/chemex.png',
      steps: [
        'Wet thick Chemex filter thoroughly and add medium-coarse grounds.',
        'Saturate with 60ml water to degas, then pour steadily in pulses.',
        'Reach 500ml total and remove filter once dripping slows.',
      ],
    ),
    BrewGuide(
      imageAsset: 'assets/images/brew_guides/frenchPress.png',
      steps: [
        'Add coarse-ground coffee and pour 480ml hot water evenly.',
        'Steep uncovered for 4 minutes, then gently break and skim crust.',
        'Press plunger slowly to the bottom and decant immediately.',
      ],
    ),
  ];
}
