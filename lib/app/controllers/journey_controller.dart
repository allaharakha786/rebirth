import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/journey_content.dart';
import '../routes/app_routes.dart';
import '../services/content_service.dart';
import '../services/identity_normalizer.dart';

class JourneyController extends GetxController {
  JourneyController({ContentService? contentService})
    : _contentService = contentService ?? const LocalContentService();

  final ContentService _contentService;
  final identityInput = TextEditingController();
  final identityFocus = FocusNode();

  final selectedPath = ''.obs;
  final identity = ''.obs;
  final content = Rxn<JourneyContent>();
  final practiceCompleted = false.obs;

  bool _navigating = false;
  Timer? _navUnlock;

  JourneyContent get safeContent => content.value ?? JourneyContent.fallback;

  bool get hasPath => selectedPath.value.isNotEmpty;
  bool get isIamPath => selectedPath.value == JourneyPaths.iam;
  bool get canContinueIdentity =>
      IdentityNormalizer.isValid(identityInput.text);

  String get journeyLabel {
    if (isIamPath) {
      if (identity.value.trim().isEmpty) return 'I AM';
      return IdentityNormalizer.displayPhrase(identity.value);
    }
    if (selectedPath.value.isEmpty) return '';
    return selectedPath.value.toUpperCase();
  }

  String get identityPhrase => journeyLabel;

  String get introTitle =>
      isIamPath ? 'What are you becoming?' : safeContent.introTitle;

  String get introMessage => isIamPath
      ? 'Declare your identity to begin the work of becoming.'
      : safeContent.introMessage;

  String get displayWord => isIamPath ? 'I AM' : safeContent.displayWord;

  void selectPath(String path) {
    selectedPath.value = path;
    practiceCompleted.value = false;
    if (path != JourneyPaths.iam) {
      content.value = _contentService.forPath(path);
    }
  }

  void saveIdentityFromField() {
    identity.value = IdentityNormalizer.normalize(identityInput.text);
  }

  bool get canContinueFromNeed {
    if (!hasPath) return false;
    if (isIamPath) return canContinueIdentity;
    return true;
  }

  void continueFromWelcome() {
    _go(Routes.focus, push: true);
  }

  void continueFromCheckIn() {
    if (!hasPath) return;
    _go(Routes.need, push: true);
  }

  void continueFromNeed() {
    if (!canContinueFromNeed) return;
    if (isIamPath) {
      saveIdentityFromField();
      if (!IdentityNormalizer.isValid(identity.value)) return;
      identityFocus.unfocus();
      content.value = _contentService.forIdentity(identity.value);
    } else {
      content.value = _contentService.forPath(selectedPath.value);
    }
    _go(Routes.guidance, push: true);
  }

  void continueFromGuidance() {
    _go(Routes.affirmation, push: true);
  }

  void continueFromAffirmation() {
    _go(Routes.practice, push: true);
  }

  void completePractice() {
    practiceCompleted.value = true;
    _go(Routes.completed, push: true);
  }

  void startAgain() {
    _resetJourney();
    _go(Routes.welcome, replaceAll: true);
  }

  void returnHome() {
    if (Get.currentRoute == Routes.completed) {
      Get.back();
      return;
    }
    _go(Routes.welcome, replaceAll: true);
  }

  void _resetJourney() {
    identityInput.clear();
    identity.value = '';
    selectedPath.value = '';
    content.value = null;
    practiceCompleted.value = false;
  }

  void _go(String route, {bool push = false, bool replaceAll = false}) {
    if (_navigating) return;
    _navigating = true;
    try {
      if (replaceAll) {
        Get.offAllNamed(route);
      } else if (push) {
        Get.toNamed(route);
      } else {
        Get.offNamed(route);
      }
    } finally {
      _navUnlock?.cancel();
      _navUnlock = Timer(const Duration(milliseconds: 300), () {
        _navigating = false;
      });
    }
  }

  @override
  void onClose() {
    _navUnlock?.cancel();
    identityInput.dispose();
    identityFocus.dispose();
    super.onClose();
  }
}
