import 'package:get/get.dart';

import '../../../../core/services/session_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  final SessionService _session = Get.find<SessionService>();

  @override
  void onReady() {
    super.onReady();
    _routeNext();
  }

  Future<void> _routeNext() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!_session.onboardingCompleted.value) {
      Get.offAllNamed(AppRoutes.onboarding);
      return;
    }
    if (!_session.loggedIn.value) {
      Get.offAllNamed(AppRoutes.auth);
      return;
    }
    Get.offAllNamed(AppRoutes.shell);
  }
}
