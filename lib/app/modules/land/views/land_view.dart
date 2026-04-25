import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../controllers/land_controller.dart';

class LandView extends GetView<LandController> {
  const LandView({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final tabScaffold = DefaultTabController(
      length: 3,
      child: Column(
        children: [
          if (!embedded)
            const SizedBox.shrink()
          else
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'জমি টুলস',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          const TabBar(
            tabs: [
              Tab(text: 'কনভার্সন'),
              Tab(text: 'ক্যালকুলেটর'),
              Tab(text: 'উত্তরাধিকার'),
            ],
          ),
          const Expanded(
            child: TabBarView(
              children: [
                _ConversionTab(),
                _AreaTab(),
                _InheritanceTab(),
              ],
            ),
          ),
        ],
      ),
    );

    if (embedded) {
      return SafeArea(child: tabScaffold);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('জমি টুলস')),
      body: tabScaffold,
    );
  }
}

class _ConversionTab extends GetView<LandController> {
  const _ConversionTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Land Unit Conversion',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'সাধারণভাবে ব্যবহৃত ইউনিট: sqft, katha, shotok, bigha, acre, sqm',
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller.conversionInputController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'পরিমাণ লিখুন',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => DropdownButtonFormField<String>(
                        initialValue: controller.fromUnit.value,
                        items: controller.units
                            .map(
                              (unit) => DropdownMenuItem<String>(
                                value: unit,
                                child: Text(unit),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.fromUnit.value = value;
                          }
                        },
                        decoration: const InputDecoration(labelText: 'From'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Obx(
                      () => DropdownButtonFormField<String>(
                        initialValue: controller.toUnit.value,
                        items: controller.units
                            .map(
                              (unit) => DropdownMenuItem<String>(
                                value: unit,
                                child: Text(unit),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.toUnit.value = value;
                          }
                        },
                        decoration: const InputDecoration(labelText: 'To'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: controller.convertUnit,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('কনভার্ট করুন'),
                ),
              ),
              const SizedBox(height: 14),
              Obx(
                () => Text(
                  controller.convertedResult.value.isEmpty
                      ? 'ফলাফল এখানে দেখাবে'
                      : controller.convertedResult.value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AreaTab extends GetView<LandController> {
  const _AreaTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Land Calculator',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'আয়তাকার জমির দৈর্ঘ্য ও প্রস্থ (ফুটে) দিয়ে হিসাব করুন।',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller.lengthInputController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'দৈর্ঘ্য (ফুট)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller.widthInputController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'প্রস্থ (ফুট)',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: controller.calculateArea,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('হিসাব করুন'),
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildResultTile('sqft', controller.areaSquareFeet.value),
                    _buildResultTile('shotok', controller.areaInShotok.value),
                    _buildResultTile('katha', controller.areaInKatha.value),
                    _buildResultTile('bigha', controller.areaInBigha.value),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InheritanceTab extends GetView<LandController> {
  const _InheritanceTab();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: AppColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Land Inheritance Calculator',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'প্রাথমিকভাবে সমান ভাগে অংশ দেখায়। পরে নিয়ম-ভিত্তিক উন্নত ভার্সন যোগ করা যাবে।',
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller.totalLandInputController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'মোট জমি (শতক)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller.heirsInputController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'উত্তরাধিকারীর সংখ্যা',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: controller.calculateInheritance,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('ভাগ হিসাব করুন'),
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => Text(
                  controller.inheritanceMessage.value.isEmpty
                      ? 'ফলাফল এখানে দেখাবে'
                      : controller.inheritanceMessage.value,
                  style: const TextStyle(height: 1.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

Widget _buildResultTile(String title, double value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      '$title: ${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 3)}',
      style: const TextStyle(fontWeight: FontWeight.w600),
    ),
  );
}
