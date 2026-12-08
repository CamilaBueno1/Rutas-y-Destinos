import 'package:material_ui/material_ui.dart';

import 'destinations.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sitios turísticos',
      home: const DestinationCatalog(),
    );
  }
}

class DestinationCatalog extends StatefulWidget {
  const DestinationCatalog({super.key});

  @override
  State<DestinationCatalog> createState() => _DestinationCatalogState();
}

class _DestinationCatalogState extends State<DestinationCatalog> {
  final _favorites = ValueNotifier<Set<String>>({'oeschinen'});
  int _selectedTab = 0;

  void _toggleFavorite(String id) {
    final favorites = {..._favorites.value};
    if (!favorites.remove(id)) {
      favorites.add(id);
    }
    _favorites.value = favorites;
  }

  void _showDestination(Destination destination) {
    showDialog<void>(
      context: context,
      builder: (context) => ValueListenableBuilder<Set<String>>(
        valueListenable: _favorites,
        builder: (context, favorites, child) => DestinationDialog(
          destination: destination,
          isFavorite: favorites.contains(destination.id),
          onToggleFavorite: () => _toggleFavorite(destination.id),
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
      appBar: AppBar(title: const Text('Sitios turísticos')),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explorar'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmarks_outlined),
            label: 'Favoritos',
          ),
        ],
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: _favorites,
        builder: (context, favorites, child) {
          final visibleDestinations = _selectedTab == 0
              ? destinations
              : destinations
                    .where((site) => favorites.contains(site.id))
                    .toList();
          if (visibleDestinations.isEmpty) {
            return const Center(child: Text('Aún no tienes sitios favoritos.'));
          }
          return ListView.builder(
            key: PageStorageKey(_selectedTab),
            padding: const EdgeInsets.all(16),
            itemCount: visibleDestinations.length + (_selectedTab == 0 ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == visibleDestinations.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: ParentWidget()),
                );
              }
              final site = visibleDestinations[index];
              return Card(
                key: ValueKey(site.id),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    if (site.id == 'oeschinen')
                      Image.asset(
                        'images/lake.jpg',
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ListTile(
                      title: Text(site.name),
                      subtitle: Text(site.location),
                      onTap: () => _showDestination(site),
                      trailing: FavoriteWidget(
                        isFavorite: favorites.contains(site.id),
                        count: site.favoriteCount,
                        onPressed: () => _toggleFavorite(site.id),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class FavoriteWidget extends StatelessWidget {
  const FavoriteWidget({
    super.key,
    required this.isFavorite,
    required this.count,
    required this.onPressed,
  });

  final bool isFavorite;
  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos',
          icon: Icon(isFavorite ? Icons.star : Icons.star_border),
          color: Theme.of(context).colorScheme.primary,
          onPressed: onPressed,
        ),
        Text('${count + (isFavorite ? 1 : 0)}'),
      ],
    );
  }
}

class DestinationDialog extends StatelessWidget {
  const DestinationDialog({
    super.key,
    required this.destination,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final Destination destination;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(destination.name),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(destination.location),
          const SizedBox(height: 16),
          Text(destination.description),
          const SizedBox(height: 16),
          Text('Qué hacer', style: Theme.of(context).textTheme.titleSmall),
          Text(destination.activity),
        ],
      ),
      actions: [
        FavoriteWidget(
          isFavorite: isFavorite,
          count: destination.favoriteCount,
          onPressed: onToggleFavorite,
        ),
        IconButton(
          tooltip: 'Cerrar detalle',
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

// ParentWidget manages the state for TapboxB.

//------------------------ ParentWidget --------------------------------

class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});

  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  bool _active = false;

  void _handleTapboxChanged(bool newValue) {
    setState(() {
      _active = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TapboxB(active: _active, onChanged: _handleTapboxChanged),
    );
  }
}

//------------------------- TapboxB ----------------------------------

class TapboxB extends StatelessWidget {
  const TapboxB({super.key, this.active = false, required this.onChanged});

  final bool active;
  final ValueChanged<bool> onChanged;

  void _handleTap() {
    onChanged(!active);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: active ? Colors.lightGreen[700] : Colors.grey[600],
        ),
        child: Center(
          child: Text(
            active ? 'Active' : 'Inactive',
            style: const TextStyle(fontSize: 32, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
