import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const RebirthApp());
}

class RebirthApp extends StatelessWidget {
  const RebirthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'REBIRTH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialBinding: AppBinding(),
      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final clamped = media.textScaler.scale(1.0).clamp(0.90, 1.12);
        return MediaQuery(
          data: media.copyWith(textScaler: TextScaler.linear(clamped)),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
