import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('la estrella alterna el favorito y su contador', (tester) async {
    await tester.pumpWidget(const MyApp());
    final lake = find.byKey(const ValueKey('oeschinen'));

    expect(
      find.descendant(of: lake, matching: find.byIcon(Icons.star_border)),
      findsOneWidget,
    );
    expect(find.descendant(of: lake, matching: find.text('0')), findsOneWidget);

    await tester.tap(
      find.descendant(of: lake, matching: find.byType(IconButton)),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: lake, matching: find.byIcon(Icons.star)),
      findsOneWidget,
    );
    expect(find.descendant(of: lake, matching: find.text('1')), findsOneWidget);

    await tester.tap(
      find.descendant(of: lake, matching: find.byType(IconButton)),
    );
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: lake, matching: find.byIcon(Icons.star_border)),
      findsOneWidget,
    );
    expect(find.descendant(of: lake, matching: find.text('0')), findsOneWidget);
  });
}
