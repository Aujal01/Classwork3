// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:classwork_app/app.dart';

void main() {
  testWidgets('Student details form navigates to output page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ClassworkApp());

    await tester.enterText(find.byKey(const Key('firstName')), 'Ram');
    await tester.enterText(find.byKey(const Key('lastName')), 'Shrestha');
    await tester.tap(find.byKey(const Key('gender')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('department')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('IT').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('showDetails')));
    await tester.pumpAndSettle();

    expect(find.text('Student Output'), findsOneWidget);
    expect(find.text('First Name: Ram'), findsOneWidget);
    expect(find.text('Last Name: Shrestha'), findsOneWidget);
    expect(find.text('Gender: Female'), findsOneWidget);
  });
}
