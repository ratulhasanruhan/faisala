import 'package:get_storage/get_storage.dart';

class StorageService {
  StorageService() : _box = GetStorage();

  static const _onboardingKey = 'onboarding_completed';
  static const _loggedInKey = 'logged_in';
  static const _phoneKey = 'phone_number';

  final GetStorage _box;

  bool get isOnboardingDone => _box.read<bool>(_onboardingKey) ?? false;
  bool get isLoggedIn => _box.read<bool>(_loggedInKey) ?? false;
  String get phoneNumber => _box.read<String>(_phoneKey) ?? '';

  Future<void> completeOnboarding() async {
    await _box.write(_onboardingKey, true);
  }

  Future<void> setLogin({
    required bool value,
    String phoneNumber = '',
  }) async {
    await _box.write(_loggedInKey, value);
    if (phoneNumber.isNotEmpty) {
      await _box.write(_phoneKey, phoneNumber);
    }
    if (!value) {
      await _box.remove(_phoneKey);
    }
  }
}
