import 'package:get/get.dart';

import '../../../../core/services/appwrite_client.dart';

class HomeController extends GetxController {
  final isPinging = false.obs;
  final pingMessage = ''.obs;

  Future<void> sendPing() async {
    isPinging.value = true;
    pingMessage.value = '';

    try {
      await client.ping();
      pingMessage.value = 'Ping sent successfully.';
    } catch (_) {
      pingMessage.value = 'Ping failed. Please check endpoint/project setup.';
    } finally {
      isPinging.value = false;
    }
  }
}
