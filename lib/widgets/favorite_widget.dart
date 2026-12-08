import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({
    super.key,
    required this.isFavorite,
    required this.count,
    required this.onChanged,
  });

  final bool isFavorite;
  final int count;
  final ValueChanged<bool> onChanged;

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  late bool _isFavorite = widget.isFavorite;

  @override
  void didUpdateWidget(covariant FavoriteWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavorite != widget.isFavorite) {
      _isFavorite = widget.isFavorite;
    }
  }

  void _toggle() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onChanged(_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: _isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos',
      isSelected: _isFavorite,
      onPressed: _toggle,
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        side: const BorderSide(color: clayShadow),
        foregroundColor: espresso,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: const StadiumBorder(),
      ),
      icon: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _isFavorite ? Icons.star : Icons.star_border,
            size: 20,
            color: _isFavorite ? terracotta : darkTerracotta,
          ),
          const SizedBox(width: 5),
          Text(
            '${widget.count + (_isFavorite ? 1 : 0)}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
