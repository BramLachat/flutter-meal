// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_meal/main.dart';

void main() {
  testWidgets('Home page renders without app bar or add button', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the counter displays 0 and the header and '+' button are gone.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('Flutter Demo Home Page'), findsNothing);
    expect(find.byIcon(Icons.add), findsNothing);
  });

  testWidgets('Swiping left to right opens the navigation drawer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Drawer is initially closed.
    expect(find.byType(NavigationDrawer), findsNothing);

    // Swipe from left to right starting from the middle of the screen.
    await tester.dragFrom(const Offset(100, 300), const Offset(300, 0));
    await tester.pumpAndSettle();

    // Verify drawer is open with navigation destinations.
    expect(find.byType(NavigationDrawer), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    // Selecting a destination updates the body and closes the drawer.
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationDrawer), findsNothing);
    expect(find.text('Settings'), findsOneWidget);
  });
}
