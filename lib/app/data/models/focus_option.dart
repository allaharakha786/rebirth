class FocusOption {
  const FocusOption({
    required this.id,
    required this.label,
    this.subtitle,
    this.featured = false,
  });

  final String id;
  final String label;
  final String? subtitle;
  final bool featured;
}

class FocusCatalog {
  FocusCatalog._();

  static const options = <FocusOption>[
    FocusOption(id: 'peace', label: 'Peace'),
    FocusOption(id: 'clarity', label: 'Clarity'),
    FocusOption(id: 'motivation', label: 'Motivation'),
    FocusOption(id: 'confidence', label: 'Confidence'),
    FocusOption(id: 'purpose', label: 'Purpose'),
    FocusOption(id: 'direction', label: 'Direction'),
    FocusOption(
      id: 'iam',
      label: 'I AM — I’m becoming something',
      subtitle: 'For those undergoing profound transformation.',
      featured: true,
    ),
  ];
}
