import 'package:material_ui/material_ui.dart';

import 'screens/destination_catalog.dart';
import 'theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rutas y Destinos',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const DestinationCatalog(),
    );
  }
}
