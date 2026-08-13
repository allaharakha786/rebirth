import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../controllers/journey_controller.dart';
import '../modules/affirmation/affirmation_view.dart';
import '../modules/completed/completed_view.dart';
import '../modules/focus/focus_view.dart';
import '../modules/guidance/guidance_view.dart';
import '../modules/identity/identity_view.dart';
import '../modules/practice/practice_view.dart';
import '../modules/welcome/welcome_view.dart';
import '../services/content_service.dart';
import 'app_routes.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ContentService>(const LocalContentService(), permanent: true);
    Get.put(
      JourneyController(contentService: Get.find<ContentService>()),
      permanent: true,
    );
  }
}

class AppPages {
  AppPages._();

  static const initial = Routes.welcome;

  static const _duration = Duration(milliseconds: 360);

  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: Routes.welcome,
      page: () => const WelcomeView(),
      transition: Transition.fadeIn,
      curve: Curves.easeOutCubic,
      transitionDuration: const Duration(milliseconds: 420),
    ),
    GetPage(
      name: Routes.focus,
      page: () => const FocusView(),
      transition: Transition.cupertino,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.need,
      page: () => const IdentityView(),
      transition: Transition.cupertino,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.guidance,
      page: () => const GuidanceView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 380),
    ),
    GetPage(
      name: Routes.affirmation,
      page: () => const AffirmationView(),
      transition: Transition.cupertino,
      transitionDuration: _duration,
    ),
    GetPage(
      name: Routes.practice,
      page: () => const PracticeView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 380),
    ),
    GetPage(
      name: Routes.completed,
      page: () => const CompletedView(),
      transition: Transition.fadeIn,
      transitionDuration: _duration,
    ),
  ];
}
