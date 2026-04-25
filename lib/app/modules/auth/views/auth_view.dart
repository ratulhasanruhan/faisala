import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../controllers/auth_controller.dart';

class AuthView extends GetView<AuthController> {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ফয়সালা - ফোন ভেরিফিকেশন')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'লগইন / সাইনআপ',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ফোন নাম্বার দিয়ে দ্রুত প্রবেশ করুন',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              Obx(
                () => SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment<bool>(value: false, label: Text('লগইন')),
                    ButtonSegment<bool>(value: true, label: Text('সাইনআপ')),
                  ],
                  selected: {controller.isSignupMode.value},
                  onSelectionChanged: (selection) =>
                      controller.toggleMode(selection.first),
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => controller.isSignupMode.value
                    ? Column(
                        children: [
                          TextField(
                            controller: controller.nameController,
                            decoration: const InputDecoration(
                              labelText: 'আপনার নাম',
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      )
                    : const SizedBox.shrink(),
              ),
              TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'ফোন নাম্বার',
                  hintText: '01XXXXXXXXX',
                ),
              ),
              const SizedBox(height: 12),
              Obx(
                () => controller.otpSent.value
                    ? TextField(
                        controller: controller.otpController,
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        decoration: const InputDecoration(
                          labelText: 'OTP',
                          hintText: '6-digit OTP',
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              Obx(
                () => controller.errorMessage.value.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          controller.errorMessage.value,
                          style: const TextStyle(color: AppColors.danger),
                        ),
                      ),
              ),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : (controller.otpSent.value
                              ? controller.verifyOtpAndLogin
                              : controller.sendOtp),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size.fromHeight(50),
                    ),
                    child: Text(
                      controller.isLoading.value
                          ? 'অপেক্ষা করুন...'
                          : (controller.otpSent.value
                                ? 'OTP ভেরিফাই করুন'
                                : 'OTP পাঠান'),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Demo OTP: 123456',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
