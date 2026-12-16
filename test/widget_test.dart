import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fit_track/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('new user is redirected to onboarding', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FitTrackApp()));

    await tester.pumpAndSettle();

    expect(find.text('FitTrack'), findsOneWidget);
    expect(find.text('ابدأ رحلتك نحو جسم أقوى وحياة صحية'), findsOneWidget);
  });

  testWidgets('onboarding form shows validation errors', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FitTrackApp()));

    await tester.pumpAndSettle();

    await tester.tap(find.text('ابدأ رحلتك'));
    await tester.pump();

    expect(find.text('من فضلك أدخل اسمك'), findsOneWidget);
    expect(find.text('من فضلك أدخل الطول'), findsOneWidget);
    expect(find.text('من فضلك أدخل الوزن'), findsOneWidget);
  });
}
