import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../core/services/session_service.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final nameController = TextEditingController();

  final isSignupMode = false.obs;
  final otpSent = false.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final SessionService _session = Get.find<SessionService>();

  @override
  void onClose() {
    phoneController.dispose();
    otpController.dispose();
    nameController.dispose();
    super.onClose();
  }

  void toggleMode(bool signup) {
    isSignupMode.value = signup;
    errorMessage.value = '';
  }

  Future<void> sendOtp() async {
    final phone = phoneController.text.trim();
    if (!_isValidBangladeshPhone(phone)) {
      errorMessage.value = 'সঠিক ফোন নাম্বার দিন (01XXXXXXXXX)';
      return;
    }
    errorMessage.value = '';
    isLoading.value = true;

    try {
      await Future<void>.delayed(const Duration(milliseconds: 700));
      otpSent.value = true;
      Get.snackbar('OTP পাঠানো হয়েছে', 'ডেমোর জন্য 123456 ব্যবহার করুন');
    } catch (_) {
      errorMessage.value = 'OTP পাঠাতে সমস্যা হয়েছে';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifyOtpAndLogin() async {
    final otp = otpController.text.trim();
    final phone = phoneController.text.trim();
    if (otp.length != 6 || otp != '123456') {
      errorMessage.value = 'OTP সঠিক নয় (ডেমো OTP: 123456)';
      return;
    }
    if (isSignupMode.value && nameController.text.trim().isEmpty) {
      errorMessage.value = 'নাম লিখুন';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';
    try {
      await _session.loginWithPhone(phone);
      Get.offAllNamed(AppRoutes.shell);
    } catch (_) {
      errorMessage.value = 'লগইন সম্পন্ন হয়নি';
    } finally {
      isLoading.value = false;
    }
  }

  bool _isValidBangladeshPhone(String phone) {
    final normalized = phone.replaceAll(' ', '');
    final regex = RegExp(r'^(?:\+88)?01[3-9]\d{8}$');
    return regex.hasMatch(normalized);
  }
}
