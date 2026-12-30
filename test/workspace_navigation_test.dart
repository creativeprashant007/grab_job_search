import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grab_job_search/core/locator.dart';
import 'package:grab_job_search/core/services/session_manager.dart';
import 'package:grab_job_search/my_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('demo entry, tabs, routed settings, theme', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await setupLocator(demo: true, sessionStore: MemorySessionStore());
    addTearDown(locator.reset);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Get started'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings').hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Dark'));
    await tester.pumpAndSettle();
    final ctx = tester.element(find.text('Appearance'));
    expect(Theme.of(ctx).brightness, Brightness.dark);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
