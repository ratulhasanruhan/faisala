import 'package:get/get.dart';

import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/land/bindings/land_binding.dart';
import '../modules/land/views/land_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';
import '../modules/shell/bindings/shell_binding.dart';
import '../modules/shell/views/shell_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage<SplashView>(
      name: AppRoutes.splash,
      page: SplashView.new,
      binding: SplashBinding(),
    ),
    GetPage<OnboardingView>(
      name: AppRoutes.onboarding,
      page: OnboardingView.new,
      binding: OnboardingBinding(),
    ),
    GetPage<AuthView>(
      name: AppRoutes.auth,
      page: AuthView.new,
      binding: AuthBinding(),
    ),
    GetPage<ShellView>(
      name: AppRoutes.shell,
      page: ShellView.new,
      bindings: [
        ShellBinding(),
        HomeBinding(),
        LandBinding(),
      ],
    ),
    GetPage<HomeView>(
      name: AppRoutes.home,
      page: HomeView.new,
      binding: HomeBinding(),
    ),
    GetPage<LandView>(
      name: AppRoutes.land,
      page: LandView.new,
      binding: LandBinding(),
    ),
  ];
}
