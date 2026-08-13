import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:rebirth_project/app/controllers/journey_controller.dart';
import 'package:rebirth_project/app/data/models/journey_content.dart';
import 'package:rebirth_project/app/services/content_service.dart';
import 'package:rebirth_project/app/services/identity_normalizer.dart';
import 'package:rebirth_project/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const contentService = LocalContentService();

  setUp(() => Get.reset());

  testWidgets('Welcome screen renders REBIRTH brand', (tester) async {
    await tester.pumpWidget(const RebirthApp());
    await tester.pump();
    expect(find.text('REBIRTH'), findsWidgets);
    expect(find.text('BEGIN YOUR JOURNEY'), findsOneWidget);
  });

  testWidgets('I AM path opens the identity screen', (tester) async {
    await tester.pumpWidget(const RebirthApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('BEGIN YOUR JOURNEY'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.textContaining('becoming something'),
      200,
    );
    await tester.tap(find.textContaining('becoming something'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();

    expect(find.text('What are you becoming?'), findsOneWidget);
    expect(find.text('I AM'), findsOneWidget);
    expect(find.text('a musician'), findsOneWidget);
  });

  test('Identity normalizer trims, collapses spaces, and displays I AM', () {
    expect(
      IdentityNormalizer.normalize('  I   am   a musician.  '),
      'I am a musician.',
    );
    expect(IdentityNormalizer.isValid('   '), isFalse);
    expect(IdentityNormalizer.isValid(''), isFalse);
    expect(IdentityNormalizer.isValid('a musician'), isTrue);
    expect(
      IdentityNormalizer.displayPhrase('I am a musician.'),
      'I AM A MUSICIAN',
    );
    expect(IdentityNormalizer.displayPhrase('a musician'), 'I AM A MUSICIAN');
  });

  test('Peace path resolves local guidance, affirmation, and practice', () {
    final content = contentService.forPath(JourneyPaths.peace);
    expect(
      content.affirmation,
      'I allow myself to slow down and create space for peace.',
    );
    expect(content.dailyPractice, 'Take 10 quiet minutes without your phone.');
    expect(content.guidance.hasVideo, isFalse);
  });

  test('Clarity path resolves journal practice', () {
    final content = contentService.forPath(JourneyPaths.clarity);
    expect(
      content.affirmation,
      'I trust myself to recognize what truly matters.',
    );
    expect(content.dailyPractice, 'Journal for 10 minutes.');
  });

  test('I AM musician matches music content', () {
    final content = contentService.forIdentity('I am a musician.');
    expect(content.identityCategory, 'music');
    expect(
      content.affirmation,
      'I trust my creativity and honor who I am by creating consistently.',
    );
    expect(content.dailyPractice, 'Write and record 8 bars today.');
    expect(content.identity, 'I am a musician.');
  });

  test('I AM entrepreneur matches entrepreneur practice', () {
    final content = contentService.forIdentity('I am an entrepreneur.');
    expect(content.identityCategory, 'entrepreneur');
    expect(
      content.dailyPractice,
      'Write down one problem you could solve for a customer.',
    );
  });

  test('Unknown identity uses generic fallback and does not crash', () {
    final content = contentService.forIdentity('I am a historian');
    expect(content.identityCategory, 'generic');
    expect(
      content.affirmation,
      'I honor the person I am becoming by taking meaningful action every day.',
    );
    expect(content.dailyPractice, isNotEmpty);
  });

  test('Missing path uses safe fallback', () {
    final content = contentService.forPath('unknown-path');
    expect(content.path, JourneyPaths.clarity);
    expect(content.dailyPractice, isNotEmpty);
  });

  test(
    'Journey controller stores identity without destroying original input',
    () {
      final controller = JourneyController(contentService: contentService);
      controller.selectPath(JourneyPaths.iam);
      controller.identityInput.text = 'I am a musician.';
      controller.saveIdentityFromField();
      expect(controller.identity.value, 'I am a musician.');
      expect(controller.identityPhrase, 'I AM A MUSICIAN');
      expect(controller.canContinueIdentity, isTrue);
      controller.dispose();
    },
  );

  test('Empty identity cannot continue', () {
    final controller = JourneyController(contentService: contentService);
    controller.selectPath(JourneyPaths.iam);
    controller.identityInput.text = '   ';
    expect(controller.canContinueFromNeed, isFalse);
    controller.dispose();
  });
}
