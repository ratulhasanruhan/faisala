import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/services/session_service.dart';
import '../../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final SessionService _session = Get.find<SessionService>();

  final slides = const [
    (
      title: 'বাংলায় আইনি সহায়তা',
      subtitle:
          'কঠিন আইনের ভাষা না বুঝলেও হবে। ফয়সালা সহজ বাংলায় পথ দেখাবে।',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    (
      title: 'জমি ও দলিল টুলস',
      subtitle: 'জমির ইউনিট কনভার্সন, হিসাব, এবং উত্তরাধিকার ভাগ দ্রুত করুন।',
      icon: Icons.map_outlined,
    ),
    (
      title: 'বিশ্বাসযোগ্য পরবর্তী ধাপ',
      subtitle:
          'কী করতে হবে, কোন কাগজ লাগবে, কোথায় যেতে হবে - এক জায়গায় পান।',
      icon: Icons.check_circle_outline_rounded,
    ),
  ];

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  Future<void> nextOrFinish() async {
    if (currentPage.value == slides.length - 1) {
      await _session.completeOnboarding();
      Get.offAllNamed(AppRoutes.auth);
      return;
    }
    await pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  Future<void> skip() async {
    await _session.completeOnboarding();
    Get.offAllNamed(AppRoutes.auth);
  }
}
