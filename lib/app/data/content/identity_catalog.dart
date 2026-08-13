import '../models/journey_content.dart';

class IdentityCategory {
  const IdentityCategory({
    required this.id,
    required this.keywords,
    required this.guidance,
    required this.affirmation,
    required this.reflectPrompt,
    required this.dailyPractice,
    required this.practiceSupport,
  });

  final String id;
  final List<String> keywords;
  final SpiritualContent guidance;
  final String affirmation;
  final String reflectPrompt;
  final String dailyPractice;
  final String practiceSupport;
}

class IdentityCatalog {
  IdentityCatalog._();

  static const generic = IdentityCategory(
    id: 'generic',
    keywords: [],
    guidance: SpiritualContent(
      title: 'You become what you repeatedly practice.',
      message:
          'Honor this identity by giving it your attention, your creativity, and your action today.',
      path: JourneyPaths.iam,
    ),
    affirmation:
        'I honor the person I am becoming by taking meaningful action every day.',
    reflectPrompt:
        'What one action today would make this identity feel more true?',
    dailyPractice:
        'Take one small action today that the person you are becoming would take.',
    practiceSupport: 'Belief becomes identity through practice.',
  );

  static const categories = <IdentityCategory>[
    IdentityCategory(
      id: 'music',
      keywords: [
        'musician',
        'music',
        'singer',
        'rapper',
        'producer',
        'composer',
        'songwriter',
        'vocalist',
        'dj',
      ],
      guidance: SpiritualContent(
        title: 'You become what you repeatedly practice.',
        message:
            'Honor this identity by giving it your attention, your creativity, and your action today.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I trust my creativity and honor who I am by creating consistently.',
      reflectPrompt:
          'How does creating consistently change your relationship with your inner voice?',
      dailyPractice: 'Write and record 8 bars today.',
      practiceSupport: 'Honor your identity through the act of creation.',
    ),
    IdentityCategory(
      id: 'writing',
      keywords: [
        'writer',
        'author',
        'poet',
        'journalist',
        'novelist',
        'copywriter',
      ],
      guidance: SpiritualContent(
        title: 'Your voice becomes clearer each time you use it.',
        message:
            'Honor this identity by putting honest words on the page, without waiting to feel ready.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I honor who I am becoming by writing with honesty and consistency.',
      reflectPrompt: 'What wants to be written if you stop editing as you go?',
      dailyPractice: 'Write 300 words without editing.',
      practiceSupport: 'A writer is someone who returns to the page.',
    ),
    IdentityCategory(
      id: 'creative',
      keywords: [
        'artist',
        'painter',
        'designer',
        'illustrator',
        'photographer',
        'creative',
      ],
      guidance: SpiritualContent(
        title: 'Your creative identity is built in the making.',
        message:
            'Give this identity a form today. One image, one sketch, one frame is enough.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I trust my creative voice and honor it by making something real today.',
      reflectPrompt:
          'What would you create if it only had to be true, not perfect?',
      dailyPractice:
          'Create one small piece today and save it, unfinished if needed.',
      practiceSupport: 'Art becomes identity through repeated making.',
    ),
    IdentityCategory(
      id: 'entrepreneur',
      keywords: [
        'entrepreneur',
        'business owner',
        'business',
        'founder',
        'startup',
      ],
      guidance: SpiritualContent(
        title: 'You build this identity by solving one real problem.',
        message:
            'Honor who you are becoming by looking closely at someone else’s need, then acting.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I honor the builder I am becoming by taking one useful action today.',
      reflectPrompt: 'What problem could you help someone solve this week?',
      dailyPractice: 'Write down one problem you could solve for a customer.',
      practiceSupport: 'An entrepreneur is someone who serves a real need.',
    ),
    IdentityCategory(
      id: 'leader',
      keywords: ['leader', 'leadership', 'manager', 'coach', 'mentor'],
      guidance: SpiritualContent(
        title: 'Leadership is how you show up, not a title you wait for.',
        message:
            'Honor this identity by offering clarity, care, or courage to someone in your world today.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I lead with presence and honor who I am becoming through the way I show up.',
      reflectPrompt:
          'Where could your presence make someone else braver today?',
      dailyPractice: 'Offer one person a clear, kind, courageous conversation.',
      practiceSupport: 'Leadership is practiced in ordinary moments.',
    ),
    IdentityCategory(
      id: 'fitness',
      keywords: ['fitness', 'athlete', 'runner', 'trainer', 'gym', 'healthy'],
      guidance: SpiritualContent(
        title: 'The body remembers the identity you train.',
        message:
            'Honor who you are becoming with one honest session — small, complete, and done.',
        path: JourneyPaths.iam,
      ),
      affirmation:
          'I honor my strength by showing up for my body with consistency.',
      reflectPrompt:
          'What would a strong, kind commitment to your body look like today?',
      dailyPractice: 'Complete one focused 20-minute training session.',
      practiceSupport: 'The body becomes the identity you repeat.',
    ),
  ];
}
