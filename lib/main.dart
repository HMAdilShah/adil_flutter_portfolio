import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'bindings/app_bindings.dart';
import 'routes/app_routes.dart';
import 'utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.bg,
    ),
  );
  runApp(const AdilPortfolioApp());
}

class AdilPortfolioApp extends StatelessWidget {
  const AdilPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Adil Hussein — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      initialBinding: AppBindings(),
      // Named routes enable browser back/forward
      initialRoute: AppRoutes.home,
      getPages: AppRoutes.pages,
      // URL strategy for clean web URLs
      routingCallback: (routing) {
        // sync nav index when user navigates via browser
      },
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 280),
      scrollBehavior: const _SmoothScrollBehavior(),
    );
  }
}

// Enables mouse drag scrolling on web
class _SmoothScrollBehavior extends ScrollBehavior {
  const _SmoothScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.trackpad,
      };
}
