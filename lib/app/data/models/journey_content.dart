class JourneyPaths {
  JourneyPaths._();

  static const peace = 'peace';
  static const clarity = 'clarity';
  static const motivation = 'motivation';
  static const confidence = 'confidence';
  static const purpose = 'purpose';
  static const direction = 'direction';
  static const iam = 'iam';

  static const all = <String>[
    peace,
    clarity,
    motivation,
    confidence,
    purpose,
    direction,
    iam,
  ];
}

class SpiritualContent {
  const SpiritualContent({
    required this.title,
    required this.message,
    required this.path,
    this.videoUrl,
    this.identity,
  });

  final String title;
  final String message;
  final String path;
  final String? videoUrl;
  final String? identity;

  bool get hasVideo => videoUrl != null && videoUrl!.trim().isNotEmpty;
}

class JourneyContent {
  const JourneyContent({
    required this.path,
    required this.introTitle,
    required this.introMessage,
    required this.displayWord,
    required this.guidance,
    required this.affirmation,
    required this.reflectPrompt,
    required this.dailyPractice,
    required this.practiceSupport,
    this.identity,
    this.identityCategory,
  });

  final String path;
  final String introTitle;
  final String introMessage;
  final String displayWord;
  final SpiritualContent guidance;
  final String affirmation;
  final String reflectPrompt;
  final String dailyPractice;
  final String practiceSupport;
  final String? identity;
  final String? identityCategory;

  bool get isIam => path == JourneyPaths.iam;

  static const fallback = JourneyContent(
    path: JourneyPaths.clarity,
    introTitle: 'Make Space for Clarity',
    introMessage: 'Give yourself enough quiet to hear what already matters.',
    displayWord: 'CLARITY',
    guidance: SpiritualContent(
      title: 'You may not need more answers.',
      message:
          'You may simply need enough quiet to hear what already matters to you.',
      path: JourneyPaths.clarity,
    ),
    affirmation: 'I trust myself to recognize what truly matters.',
    reflectPrompt:
        'What already matters to you, if you let the noise fall away?',
    dailyPractice: 'Journal for 10 minutes.',
    practiceSupport: 'Clarity arrives when you make space to listen.',
  );
}
