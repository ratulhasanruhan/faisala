import 'package:get/get.dart';

import '../../core/services/storage_service.dart';
import '../../core/services/session_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<StorageService>(StorageService(), permanent: true);
    Get.put<SessionService>(SessionService(), permanent: true);
  }
}
