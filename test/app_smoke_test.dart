import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab_job_search/core/locator.dart';
import 'package:grab_job_search/core/services/session_manager.dart';
import 'package:grab_job_search/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() {
  testWidgets('guest landing opens the sign-in form', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await setupLocator(demo: true, sessionStore: MemorySessionStore());
    addTearDown(locator.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Get started'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
  });
}
