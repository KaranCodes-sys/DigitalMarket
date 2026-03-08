enum FestivalPreset {
  diwali,
  holi,
  independenceDay,
  luxury,
  minimalist,
}

extension FestivalPresetDisplay on FestivalPreset {
  String get label {
    switch (this) {
      case FestivalPreset.diwali:
        return 'Diwali';
      case FestivalPreset.holi:
        return 'Holi';
      case FestivalPreset.independenceDay:
        return 'Independence Day';
      case FestivalPreset.luxury:
        return 'Luxury';
      case FestivalPreset.minimalist:
        return 'Minimalist';
    }
  }
}
