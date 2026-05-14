import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chatapp/features/splash/splash_page.dart';

void main() {
  testWidgets('SplashPage builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashPage(),
      ),
    );

    expect(find.byType(SplashPage), findsOneWidget);
  });
}
