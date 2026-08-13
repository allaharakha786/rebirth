import '../models/journey_content.dart';

class PathCatalog {
  PathCatalog._();

  static const content = <String, JourneyContent>{
    JourneyPaths.peace: JourneyContent(
      path: JourneyPaths.peace,
      introTitle: 'Find Your Peace',
      introMessage:
          'Slow down, release the pressure, and create space to return to yourself.',
      displayWord: 'PEACE',
      guidance: SpiritualContent(
        title: 'You do not need to solve everything at once.',
        message:
            'Give yourself permission to slow down and return to the present moment.',
        path: JourneyPaths.peace,
      ),
      affirmation: 'I allow myself to slow down and create space for peace.',
      reflectPrompt:
          'What would feel lighter if you stopped carrying it today?',
      dailyPractice: 'Take 10 quiet minutes without your phone.',
      practiceSupport: 'Peace grows in the space you protect.',
    ),
    JourneyPaths.clarity: JourneyContent(
      path: JourneyPaths.clarity,
      introTitle: 'Make Space for Clarity',
      introMessage:
          'You may not need more answers — only enough quiet to hear.',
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
    ),
    JourneyPaths.motivation: JourneyContent(
      path: JourneyPaths.motivation,
      introTitle: 'Begin Before You Feel Ready',
      introMessage:
          'Motivation follows the first small step, not the other way around.',
      displayWord: 'MOTIVATION',
      guidance: SpiritualContent(
        title: 'You do not have to wait for perfect motivation.',
        message:
            'Take the smallest honest step. Movement is what brings the energy back.',
        path: JourneyPaths.motivation,
      ),
      affirmation: 'I do not need to feel ready to take my next step.',
      reflectPrompt:
          'What is the smallest step you could take in the next hour?',
      dailyPractice: 'Take the smallest next action you have been avoiding.',
      practiceSupport: 'Action is how motivation is built.',
    ),
    JourneyPaths.confidence: JourneyContent(
      path: JourneyPaths.confidence,
      introTitle: 'Trust Yourself in Motion',
      introMessage:
          'Confidence is built by courageous small actions, not by waiting.',
      displayWord: 'CONFIDENCE',
      guidance: SpiritualContent(
        title: 'Trust yourself enough to be seen.',
        message:
            'Courage is not the absence of uncertainty. It is taking one true action inside it.',
        path: JourneyPaths.confidence,
      ),
      affirmation:
          'I trust myself enough to take action even when I feel uncertain.',
      reflectPrompt:
          'Where could a small act of courage change how you see yourself?',
      dailyPractice: 'Have one conversation you normally avoid.',
      practiceSupport: 'Confidence is evidence you give yourself.',
    ),
    JourneyPaths.purpose: JourneyContent(
      path: JourneyPaths.purpose,
      introTitle: 'Return to What Feels Alive',
      introMessage:
          'Purpose lives in values, meaningful work, and what makes you feel alive.',
      displayWord: 'PURPOSE',
      guidance: SpiritualContent(
        title: 'Follow what makes you feel alive.',
        message:
            'Purpose is not a title. It is the work, the values, and the aliveness you return to.',
        path: JourneyPaths.purpose,
      ),
      affirmation: 'I am willing to explore what gives my life meaning.',
      reflectPrompt:
          'When did you last feel deeply alive, and what were you doing?',
      dailyPractice:
          'Write down one activity that makes you feel deeply alive.',
      practiceSupport: 'Purpose is remembered through honest attention.',
    ),
    JourneyPaths.direction: JourneyContent(
      path: JourneyPaths.direction,
      introTitle: 'Choose the Next Step',
      introMessage:
          'You do not need the entire path. You only need the next true step.',
      displayWord: 'DIRECTION',
      guidance: SpiritualContent(
        title: 'You do not need the whole map.',
        message:
            'Choose the next step. Direction reveals itself through movement.',
        path: JourneyPaths.direction,
      ),
      affirmation: 'I do not need the whole map. I only need the next step.',
      reflectPrompt: 'What is the one next step you can take this week?',
      dailyPractice: 'Write down the one next step you can take this week.',
      practiceSupport: 'Direction is chosen, then walked.',
    ),
  };
}
