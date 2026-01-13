class OriginConfig {
  final String title;
  final String description;
  final String bannerImage;

  const OriginConfig({
    required this.title,
    required this.description,
    required this.bannerImage,
  });
}

const Map<String, OriginConfig> originConfigs = {
  'Lumad': OriginConfig(
    title: 'Lumad',
    description:
        'Adorn yourself with the intricate tapestry of the south, rooted in a deep connection to the Earth and ancestral land.',
    bannerImage: 'assets/images/origins/lumad.jpg',
  ),
  'Cordillera': OriginConfig(
    title: 'Cordillera',
    description:
        'Wear the sacred geometry of the highlands, where every line honors the spirit of the mountain warrior.',
    bannerImage: 'assets/images/origins/cordillera.jpg',
  ),
  'Visayas': OriginConfig(
    title: 'Visayas',
    description:
        'Channel the "Pintados" legacy with flowing, wave-like motifs that celebrate the bravery of the island voyagers.',
    bannerImage: 'assets/images/origins/visayas.jpg',
  ),
};
