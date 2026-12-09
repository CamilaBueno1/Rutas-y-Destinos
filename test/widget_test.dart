import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/models/destinations.dart';
import 'package:flutter_application_1/screens/destination_dialog.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  test('el catálogo incluye diez sitios y sus contadores iniciales', () {
    expect(destinations.map((site) => site.id).toSet(), hasLength(10));
    expect(destinations.map((site) => site.initialFavorites), everyElement(0));
    expect(destinations.every((site) => !site.isFavorited), isTrue);
    for (final site in destinations) {
      expect(site.description, isNotEmpty);
      expect(site.activity, isNotEmpty);
    }
  });

  testWidgets('la estrella y el contador cambian al quitar y agregar', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.text('0'),
      ),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.byTooltip('Agregar a favoritos'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.byTooltip('Quitar de favoritos'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('oeschinen')),
        matching: find.text('0'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('cada sitio conserva su estado al cambiar de pestaña', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    final quito = find.byKey(const ValueKey('quito'));

    final addQuito = find.descendant(
      of: quito,
      matching: find.byTooltip('Agregar a favoritos'),
    );

    final catalogScroll = find.descendant(
      of: find.byType(ListView),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      addQuito.hitTestable(),
      160,
      scrollable: catalogScroll,
    );
    await tester.tap(addQuito);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Mis Favoritos (1)'), findsOneWidget);
    expect(find.text('Centro Histórico de Quito'), findsOneWidget);
    final removeQuito = find.descendant(
      of: quito,
      matching: find.byTooltip('Quitar de favoritos'),
    );

    await tester.scrollUntilVisible(
      removeQuito.hitTestable(),
      160,
      scrollable: catalogScroll,
    );
    await tester.tap(removeQuito);
    await tester.pumpAndSettle();
    expect(quito, findsNothing);
    expect(find.text('Mis Favoritos (0)'), findsOneWidget);
  });

  testWidgets('las dos pestañas aplican sus categorías', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).destinations,
      hasLength(2),
    );
    await tester.tap(find.text('Parques'));
    await tester.pumpAndSettle();
    expect(find.text('Parque Nacional Cotopaxi'), findsOneWidget);
    expect(find.text('Lago Oeschinen'), findsNothing);

    expect(find.byTooltip('Abrir favoritos'), findsNothing);
    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Mis Favoritos (0)'), findsOneWidget);
    expect(find.text('Aún no tienes sitios favoritos.'), findsOneWidget);
    await tester.tap(find.text('Explorar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Senderos'));
    await tester.pumpAndSettle();
    expect(find.text('Lago Oeschinen'), findsOneWidget);
  });

  testWidgets(
    'la búsqueda encuentra destinos y muestra cuando no hay resultados',
    (tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Quilotoa');
      await tester.pumpAndSettle();

      expect(find.text('Santuario de Quilotoa'), findsOneWidget);
      expect(find.text('Lago Oeschinen'), findsNothing);

      await tester.enterText(find.byType(TextField), 'Destino inexistente');
      await tester.pumpAndSettle();
      expect(find.text('Santuario de Quilotoa'), findsNothing);
      expect(
        find.text('No encontramos destinos para esta búsqueda.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('el detalle muestra la información y comparte los favoritos', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 640);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    await tester.pumpWidget(const MyApp());

    final details = find.descendant(
      of: find.byKey(const ValueKey('oeschinen')),
      matching: find.text('Más información'),
    );
    await tester.ensureVisible(details);
    await tester.pumpAndSettle();
    await tester.tap(details);
    await tester.pumpAndSettle();

    final dialog = find.byType(DestinationDialog);
    expect(dialog, findsOneWidget);
    expect(
      find.descendant(of: dialog, matching: find.text('Cerrar')),
      findsNothing,
    );
    expect(
      find.ancestor(of: dialog, matching: find.byType(BottomSheet)),
      findsOneWidget,
    );
    for (final label in ['Llamar', 'Ruta', 'Compartir']) {
      expect(
        find.descendant(of: dialog, matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(find.text(destinations.first.description), findsOneWidget);
    expect(find.text(destinations.first.activity), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: dialog,
        matching: find.byTooltip('Agregar a favoritos'),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: dialog, matching: find.text('1')),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Cerrar detalle'));
    await tester.pumpAndSettle();
    expect(dialog, findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
