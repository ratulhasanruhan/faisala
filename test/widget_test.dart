import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:faisala/app/modules/splash/views/splash_view.dart';

void main() {
  testWidgets('Faisala splash renders', (WidgetTester tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SplashView()));

    expect(find.text('ফয়সালা'), findsOneWidget);
  });
}
