import 'package:get/get.dart';

import 'storage_service.dart';

class SessionService extends GetxService {
  StorageService get _storage => Get.find<StorageService>();

  final onboardingCompleted = false.obs;
  final loggedIn = false.obs;
  final phoneNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
    refresh();
  }

  void refresh() {
    onboardingCompleted.value = _storage.isOnboardingDone;
    loggedIn.value = _storage.isLoggedIn;
    phoneNumber.value = _storage.phoneNumber;
  }

  Future<void> completeOnboarding() async {
    await _storage.completeOnboarding();
    refresh();
  }

  Future<void> loginWithPhone(String phone) async {
    await _storage.setLogin(value: true, phoneNumber: phone);
    refresh();
  }

  Future<void> logout() async {
    await _storage.setLogin(value: false);
    refresh();
  }
}
