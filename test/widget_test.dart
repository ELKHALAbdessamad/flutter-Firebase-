import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_smart_application/Screens/home.page.dart';
import 'package:flutter_smart_application/main.dart';

void main() {
  testWidgets('Signed-out users cannot open the home route', (tester) async {
    tester.binding.platformDispatcher.defaultRouteNameTestValue = '/home';
    addTearDown(
      tester.binding.platformDispatcher.clearDefaultRouteNameTestValue,
    );
    await tester.pumpWidget(MyApp(authState: Stream.value(null)));
    await tester.pumpAndSettle();

    expect(find.text('Login Page'), findsOneWidget);
    expect(find.text('Home Page'), findsNothing);

    await tester.tap(find.text("Don't have an account? Register"));
    await tester.pumpAndSettle();
    expect(find.text('Register'), findsOneWidget);
  });

  testWidgets('Home and drawer profile display the signed-in email', (
    tester,
  ) async {
    const email = 'profile-test@example.com';
    await tester.pumpWidget(const MaterialApp(home: HomePage(email: email)));

    expect(find.text('ELKHAL ABDESSAMAD'), findsOneWidget);
    expect(find.text(email), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: find.byType(Drawer), matching: find.text(email)),
      findsOneWidget,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    final profile = find.byType(AlertDialog);
    expect(
      find.descendant(of: profile, matching: find.text('ELKHAL ABDESSAMAD')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: profile, matching: find.text(email)),
      findsOneWidget,
    );
  });
}
