import '../data/content/identity_catalog.dart';
import '../data/content/path_catalog.dart';
import '../data/models/journey_content.dart';
import 'identity_normalizer.dart';

/// Local, deterministic personalization.
/// Swap this implementation later for AI or a backend CMS.
abstract class ContentService {
  JourneyContent forPath(String path);
  JourneyContent forIdentity(String identity);
  JourneyContent resolve({required String path, String? identity});
}

class LocalContentService implements ContentService {
  const LocalContentService();

  @override
  JourneyContent forPath(String path) {
    return PathCatalog.content[path] ?? JourneyContent.fallback;
  }

  @override
  JourneyContent forIdentity(String identity) {
    final stored = IdentityNormalizer.normalize(identity);
    final category = _matchCategory(stored);
    final guidance = category.guidance.copyWithIdentity(stored);

    return JourneyContent(
      path: JourneyPaths.iam,
      introTitle: 'What are you becoming?',
      introMessage: 'Declare your identity to begin the work of becoming.',
      displayWord: 'I AM',
      guidance: guidance,
      affirmation: category.affirmation,
      reflectPrompt: category.reflectPrompt,
      dailyPractice: category.dailyPractice,
      practiceSupport: category.practiceSupport,
      identity: stored,
      identityCategory: category.id,
    );
  }

  @override
  JourneyContent resolve({required String path, String? identity}) {
    if (path.isEmpty) return JourneyContent.fallback;
    if (path == JourneyPaths.iam) {
      final value = identity ?? '';
      if (!IdentityNormalizer.isValid(value)) {
        return forIdentity('myself');
      }
      return forIdentity(value);
    }
    return forPath(path);
  }

  IdentityCategory _matchCategory(String identity) {
    final haystack = identity.toLowerCase();
    for (final category in IdentityCatalog.categories) {
      for (final keyword in category.keywords) {
        final pattern = RegExp(
          '\\b${RegExp.escape(keyword)}\\b',
          caseSensitive: false,
        );
        if (pattern.hasMatch(haystack)) return category;
      }
    }
    return IdentityCatalog.generic;
  }
}

extension on SpiritualContent {
  SpiritualContent copyWithIdentity(String identity) {
    return SpiritualContent(
      title: title,
      message: message,
      path: path,
      videoUrl: videoUrl,
      identity: identity,
    );
  }
}
