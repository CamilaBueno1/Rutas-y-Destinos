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
  bool _pressed = false;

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
    return Semantics(
      button: true,
      selected: _isFavorite,
      label: _isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos',
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.92 : 1,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: IconButton(
            tooltip: _isFavorite
                ? 'Quitar de favoritos'
                : 'Agregar a favoritos',
            isSelected: _isFavorite,
            onPressed: _toggle,
            style: IconButton.styleFrom(
              backgroundColor: _isFavorite
                  ? const Color(0xEAF7C7B4)
                  : const Color(0xEFFFFFFF),
              foregroundColor: _isFavorite ? darkTerracotta : espresso,
              side: BorderSide(
                color: _isFavorite
                    ? const Color(0xB8FFFFFF)
                    : const Color(0xD9FFFFFF),
                width: 1.2,
              ),
              minimumSize: const Size(48, 48),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: const StadiumBorder(),
              elevation: _isFavorite ? 7 : 4,
              shadowColor: const Color(0x55704B3A),
            ),
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  switchInCurve: Curves.elasticOut,
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    _isFavorite ? Icons.star : Icons.star_border,
                    key: ValueKey(_isFavorite),
                    size: 21,
                    color: _isFavorite ? terracotta : darkTerracotta,
                  ),
                ),
                const SizedBox(width: 5),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: _isFavorite ? darkTerracotta : espresso,
                  ),
                  child: Text('${widget.count + (_isFavorite ? 1 : 0)}'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
