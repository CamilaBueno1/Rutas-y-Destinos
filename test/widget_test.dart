import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/destinations.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  test('el catálogo incluye el lago de la guía y diez sitios adicionales', () {
    expect(destinations.length, 11);
    expect(destinations.map((site) => site.id).toSet(), hasLength(11));
    for (final site in destinations) {
      expect(site.description, isNotEmpty);
      expect(site.activity, isNotEmpty);
    }
  });

  testWidgets('la estrella y el contador cambian al quitar y agregar', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('41'), findsOneWidget);

    await tester.tap(find.byTooltip('Quitar de favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('40'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.byTooltip('Agregar a favoritos'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('41'), findsOneWidget);
  });

  testWidgets('cada sitio conserva su estado al cambiar de pestaña', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final quito = find.byKey(const ValueKey('quito'));

    expect(quito, findsOneWidget);
    final addQuito = find.descendant(
      of: quito,
      matching: find.byTooltip('Agregar a favoritos'),
    );

    await tester.scrollUntilVisible(addQuito.hitTestable(), 160);
    await tester.tap(addQuito);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Lago Oeschinen'), findsOneWidget);
    expect(quito, findsOneWidget);
    final removeQuito = find.descendant(
      of: quito,
      matching: find.byTooltip('Quitar de favoritos'),
    );

    await tester.scrollUntilVisible(removeQuito.hitTestable(), 160);
    await tester.tap(removeQuito);
    await tester.pumpAndSettle();
    expect(quito, findsNothing);
  });

  testWidgets('el detalle muestra la información y comparte los favoritos', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final lakeTitle = find.text('Lago Oeschinen');
    await tester.ensureVisible(lakeTitle);
    await tester.pumpAndSettle();
    await tester.tap(lakeTitle);
    await tester.pumpAndSettle();

    final dialog = find.byType(DestinationDialog);
    expect(dialog, findsOneWidget);
    expect(find.text(destinations.first.description), findsOneWidget);
    expect(find.text(destinations.first.activity), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: dialog,
        matching: find.byTooltip('Quitar de favoritos'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: dialog, matching: find.text('40')),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Cerrar detalle'));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(find.text('40'), findsOneWidget);
  });
}
