import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/destinations.dart';
import '../theme/app_theme.dart';
import 'favorite_widget.dart';
import 'glass_panel.dart';

class DestinationCard extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.site,
    required this.isFavorite,
    required this.onOpen,
    required this.onToggleFavorite,
  });

  final TouristPlace site;
  final bool isFavorite;
  final VoidCallback onOpen;
  final ValueChanged<bool> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GlassPanel(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    site.image,
                    width: double.infinity,
                    height: 190,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              site.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                                height: 1.15,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Icon(
                                  Icons.place_outlined,
                                  size: 15,
                                  color: theme.colorScheme.primary,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    site.location,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      FavoriteWidget(
                        isFavorite: isFavorite,
                        count: site.favoriteBase,
                        onChanged: onToggleFavorite,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DestinationActions(site: site),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: onOpen,
                        style: TextButton.styleFrom(
                          foregroundColor: darkTerracotta,
                          minimumSize: const Size(0, 40),
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(child: Text('Más información')),
                            Icon(Icons.arrow_outward, size: 17),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DestinationActions extends StatelessWidget {
  const DestinationActions({super.key, required this.site});

  final TouristPlace site;

  Future<void> _open(BuildContext context, Uri uri, String failure) async {
    if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    if (context.mounted) _message(context, failure);
  }

  void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final map = Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'destination': '${site.name}, ${site.location}',
    });
    final phone = site.phone;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x9AFFFDF9),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white),
      ),
      child: Row(
        children: [
          _action(
            'Llamar',
            Icons.call_outlined,
            phone == null
                ? () => _message(
                    context,
                    'Este destino no tiene un teléfono registrado.',
                  )
                : () => _open(
                    context,
                    Uri(scheme: 'tel', path: phone),
                    'No se pudo abrir el teléfono.',
                  ),
          ),
          _action(
            'Ruta',
            Icons.near_me_outlined,
            () => _open(context, map, 'No se pudo abrir Google Maps.'),
          ),
          _action('Compartir', Icons.ios_share, () async {
            await Clipboard.setData(
              ClipboardData(text: '${site.name}\n${site.location}\n$map'),
            );
            if (context.mounted) {
              _message(context, 'Enlace copiado para compartir.');
            }
          }),
        ],
      ),
    );
  }

  Widget _action(String label, IconData icon, VoidCallback onPressed) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
          foregroundColor: espresso,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          children: [
            Icon(icon, size: 16, color: darkTerracotta),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
