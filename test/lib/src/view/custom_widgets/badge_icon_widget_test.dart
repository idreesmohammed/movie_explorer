import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_explorer/src/view/custom_widgets/badge_icon_widget.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';

void main() {
  group('BadgeIconWidget UI Tests', () {
    testWidgets('displays icon with white color when count is 0', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: BadgeIconWidget(count: 0))),
      );

      final icon = tester.widget<Icon>(find.byIcon(Icons.favorite));
      expect(icon.color, GlobalTheming.white);
      expect(find.text('0'), findsNothing);
    });

    testWidgets('displays red icon and badge with count when count != 0', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: BadgeIconWidget(count: 5))),
      );

      final icon = tester.widget<Icon>(find.byIcon(Icons.favorite));
      expect(icon.color, GlobalTheming.red);
      expect(find.text('5'), findsOneWidget);
    });

    testWidgets('badge is positioned correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: BadgeIconWidget(count: 3))),
      );

      expect(find.byType(Positioned), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
    });
  });
}
