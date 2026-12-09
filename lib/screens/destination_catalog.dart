import 'package:material_ui/material_ui.dart';

import '../models/destinations.dart';
import '../theme/app_theme.dart';
import '../widgets/destination_card.dart';
import '../widgets/glass_panel.dart';
import 'destination_dialog.dart';

class DestinationCatalog extends StatefulWidget {
  const DestinationCatalog({super.key});

  @override
  State<DestinationCatalog> createState() => _DestinationCatalogState();
}

class _DestinationCatalogState extends State<DestinationCatalog> {
  final _favorites = ValueNotifier<Set<String>>({
    for (final site in destinations)
      if (site.isFavorited) site.id,
  });
  bool _showFavorites = false;
  bool _searching = false;
  String _query = '';
  PlaceCategory? _category;

  void _selectTab(int index) {
    final showFavorites = index == 1;
    if (_showFavorites == showFavorites) return;
    setState(() {
      _showFavorites = showFavorites;
      _category = null;
      _searching = false;
      _query = '';
    });
  }

  void _toggleSearch() {
    setState(() {
      _searching = !_searching;
      _query = '';
    });
  }

  void _setFavorite(String id, bool selected) {
    final favorites = {..._favorites.value};
    if (selected) {
      favorites.add(id);
    } else {
      favorites.remove(id);
    }
    _favorites.value = favorites;
  }

  void _showDestination(TouristPlace destination) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0x604A382D),
      constraints: const BoxConstraints(maxWidth: 600),
      builder: (context) => ValueListenableBuilder<Set<String>>(
        valueListenable: _favorites,
        builder: (context, favorites, child) => DestinationDialog(
          destination: destination,
          isFavorite: favorites.contains(destination.id),
          onToggleFavorite: (selected) =>
              _setFavorite(destination.id, selected),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _favorites.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: GlassPanel(
          radius: 28,
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              height: 64,
              backgroundColor: Colors.transparent,
              indicatorColor: const Color(0xB8F2CDB8),
              iconTheme: WidgetStateProperty.resolveWith(
                (states) => IconThemeData(
                  color: states.contains(WidgetState.selected)
                      ? terracotta
                      : const Color(0xFF79695D),
                  size: 23,
                ),
              ),
              labelTextStyle: WidgetStateProperty.resolveWith(
                (states) => TextStyle(
                  color: states.contains(WidgetState.selected)
                      ? darkTerracotta
                      : const Color(0xFF66574D),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            child: NavigationBar(
              selectedIndex: _showFavorites ? 1 : 0,
              onDestinationSelected: _selectTab,
              backgroundColor: Colors.transparent,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: 'Explorar',
                ),
                NavigationDestination(
                  icon: Icon(Icons.favorite_border),
                  selectedIcon: Icon(Icons.favorite),
                  label: 'Favoritos',
                ),
              ],
            ),
          ),
        ),
      ),
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF4E6D8), clayBackground, Color(0xFFE3E8E0)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ValueListenableBuilder<Set<String>>(
                valueListenable: _favorites,
                builder: (context, favorites, _) =>
                    _buildCatalog(context, favorites),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCatalog(BuildContext context, Set<String> favorites) {
    final theme = Theme.of(context);
    final source = _showFavorites
        ? destinations.where((site) => favorites.contains(site.id)).toList()
        : destinations;
    final visible = source.where((site) {
      return (_category == null || site.category.contains(_category)) &&
          '${site.name} ${site.location}'.toLowerCase().contains(_query);
    }).toList();
    final filters = _showFavorites
        ? <PlaceCategory?, String>{
            null: 'Todos (${source.length})',
            PlaceCategory.lake:
                'Lagos (${source.where((site) => site.category.contains(PlaceCategory.lake)).length})',
            PlaceCategory.waterfall:
                'Cascadas (${source.where((site) => site.category.contains(PlaceCategory.waterfall)).length})',
          }
        : <PlaceCategory?, String>{
            null: 'Todos (${source.length})',
            PlaceCategory.trail: 'Senderos',
            PlaceCategory.park: 'Parques',
            PlaceCategory.lake: 'Lagunas',
          };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_showFavorites)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Mis Favoritos (${favorites.length})',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: GlassPanel(
              radius: 32,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 6, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: _searching
                          ? TextField(
                              autofocus: true,
                              decoration: const InputDecoration(
                                hintText: 'Buscar destinos',
                                border: InputBorder.none,
                              ),
                              onChanged: (value) => setState(
                                () => _query = value.trim().toLowerCase(),
                              ),
                            )
                          : Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Rutas y Destinos',
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -0.7,
                                      foreground: Paint()
                                        ..shader =
                                            const LinearGradient(
                                              colors: [
                                                darkTerracotta,
                                                terracotta,
                                                darkTerracotta,
                                              ],
                                            ).createShader(
                                              const Rect.fromLTWH(
                                                0,
                                                0,
                                                210,
                                                36,
                                              ),
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Encuentra tu próximo lugar',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: const Color(0xFF74675D),
                                          letterSpacing: 0.2,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                    IconButton(
                      tooltip: _searching ? 'Cerrar búsqueda' : 'Buscar',
                      onPressed: _toggleSearch,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFF3E7DB),
                        foregroundColor: darkTerracotta,
                      ),
                      icon: Icon(_searching ? Icons.close : Icons.search),
                    ),
                  ],
                ),
              ),
            ),
          ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              for (final entry in filters.entries)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(entry.value),
                    selected: _category == entry.key,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _category = entry.key),
                    backgroundColor: claySurface,
                    selectedColor: const Color(0xFFE8C8B5),
                    side: BorderSide(
                      color: _category == entry.key
                          ? const Color(0xFFE8C8B5)
                          : Colors.white,
                    ),
                    shape: const StadiumBorder(),
                    elevation: 2,
                    shadowColor: clayShadow,
                    labelStyle: TextStyle(
                      color: _category == entry.key ? darkTerracotta : espresso,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (!_showFavorites)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
            child: Text(
              'Explorar Destinos',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        Expanded(
          child: visible.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      source.isEmpty
                          ? 'Aún no tienes sitios favoritos.'
                          : _query.isNotEmpty
                          ? 'No encontramos destinos para esta búsqueda.'
                          : 'No hay destinos en esta categoría.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.separated(
                  key: PageStorageKey((_showFavorites, _category)),
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                  itemCount: visible.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final site = visible[index];
                    return DestinationCard(
                      key: ValueKey(site.id),
                      site: site,
                      isFavorite: favorites.contains(site.id),
                      onOpen: () => _showDestination(site),
                      onToggleFavorite: (selected) =>
                          _setFavorite(site.id, selected),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
