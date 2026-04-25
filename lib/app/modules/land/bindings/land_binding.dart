import 'package:get/get.dart';

import '../controllers/land_controller.dart';

class LandBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LandController>(LandController.new);
  }
}
