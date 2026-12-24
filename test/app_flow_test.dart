import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meals/screens/tabs.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: TabsScreen())),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a meal can be opened and saved as a favorite', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Italian'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Spaghetti with Tomato Sauce'));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.star_border));
    await tester.pumpAndSettle();
    expect(find.text('Meal added as a favorite'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('Your Favorites'), findsOneWidget);
    expect(find.text('Spaghetti with Tomato Sauce'), findsOneWidget);
  });

  testWidgets('a filter set from the drawer hides meals', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Vegan'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hamburgers'));
    await tester.pumpAndSettle();

    expect(find.text('Classic Hamburger'), findsNothing);
    expect(find.text('Uh oh ... nothing here!'), findsOneWidget);
  });
}
