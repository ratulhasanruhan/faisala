import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class LandController extends GetxController {
  final conversionInputController = TextEditingController();
  final lengthInputController = TextEditingController();
  final widthInputController = TextEditingController();
  final totalLandInputController = TextEditingController();
  final heirsInputController = TextEditingController();

  final units = const <String>[
    'sqft',
    'katha',
    'shotok',
    'bigha',
    'acre',
    'sqm',
  ];

  final fromUnit = 'katha'.obs;
  final toUnit = 'shotok'.obs;
  final convertedResult = ''.obs;

  final areaSquareFeet = 0.0.obs;
  final areaInShotok = 0.0.obs;
  final areaInKatha = 0.0.obs;
  final areaInBigha = 0.0.obs;

  final inheritanceMessage = ''.obs;

  static const Map<String, double> _toSquareFeet = {
    'sqft': 1,
    'katha': 720,
    'shotok': 435.6,
    'bigha': 14400,
    'acre': 43560,
    'sqm': 10.7639,
  };

  @override
  void onClose() {
    conversionInputController.dispose();
    lengthInputController.dispose();
    widthInputController.dispose();
    totalLandInputController.dispose();
    heirsInputController.dispose();
    super.onClose();
  }

  void convertUnit() {
    final input = double.tryParse(conversionInputController.text.trim());
    if (input == null) {
      convertedResult.value = 'সঠিক সংখ্যা দিন';
      return;
    }

    final fromFactor = _toSquareFeet[fromUnit.value] ?? 1;
    final toFactor = _toSquareFeet[toUnit.value] ?? 1;
    final inSquareFeet = input * fromFactor;
    final output = inSquareFeet / toFactor;
    convertedResult.value =
        '${_format(output)} ${toUnit.value} (প্রায় ${_format(inSquareFeet)} sqft)';
  }

  void calculateArea() {
    final length = double.tryParse(lengthInputController.text.trim());
    final width = double.tryParse(widthInputController.text.trim());
    if (length == null || width == null) {
      areaSquareFeet.value = 0;
      areaInShotok.value = 0;
      areaInKatha.value = 0;
      areaInBigha.value = 0;
      return;
    }

    final sqft = length * width;
    areaSquareFeet.value = sqft;
    areaInShotok.value = sqft / _toSquareFeet['shotok']!;
    areaInKatha.value = sqft / _toSquareFeet['katha']!;
    areaInBigha.value = sqft / _toSquareFeet['bigha']!;
  }

  void calculateInheritance() {
    final totalLand = double.tryParse(totalLandInputController.text.trim());
    final heirs = int.tryParse(heirsInputController.text.trim());
    if (totalLand == null || heirs == null || heirs <= 0) {
      inheritanceMessage.value = 'মোট জমি ও উত্তরাধিকারীর সংখ্যা সঠিকভাবে দিন';
      return;
    }

    final each = totalLand / heirs;
    inheritanceMessage.value =
        'সমান ভাগে প্রতিজনের অংশ: ${_format(each)} শতক\n'
        'মোট: ${_format(totalLand)} শতক, উত্তরাধিকারী: $heirs জন\n'
        'নোট: এটি প্রাথমিক সহায়ক হিসাব; চূড়ান্ত আইনি বণ্টনের জন্য আইনজীবীর পরামর্শ নিন।';
  }

  String _format(double value) {
    return value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 3);
  }
}
