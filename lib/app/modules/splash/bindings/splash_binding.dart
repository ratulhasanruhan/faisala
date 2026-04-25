import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // Splash is a `GetView<SplashController>`, and `onReady` drives navigation.
    // `lazyPut` can defer registration, which prevents `onReady` from ever firing
    // if nothing eagerly accesses the controller.
    Get.put<SplashController>(SplashController());
  }
}
