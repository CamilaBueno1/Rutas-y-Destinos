import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GlassPanel extends StatelessWidget {
  const GlassPanel({super.key, required this.child, this.radius = 24});

  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final corners = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: corners,
        boxShadow: const [
          BoxShadow(
            color: liquidShadow,
            blurRadius: 24,
            spreadRadius: -4,
            offset: Offset(4, 10),
          ),
          BoxShadow(
            color: Color(0xBFFFFFFF),
            blurRadius: 14,
            spreadRadius: -6,
            offset: Offset(-5, -5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: corners,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: const RadialGradient(
                center: Alignment(-0.88, -0.95),
                radius: 1.55,
                colors: [
                  Color(0xF4FFFFFF),
                  Color(0xAEFFFDF9),
                  Color(0x65F3EEE7),
                ],
                stops: [0, 0.32, 1],
              ),
              borderRadius: corners,
            ),
            child: CustomPaint(
              foregroundPainter: _GlassRim(radius),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassRim extends CustomPainter {
  const _GlassRim(this.radius);

  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final innerRim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0x9FFFFFFF),
          Color(0x0FF5F4EF),
          Color(0x38B5C2BD),
          Color(0xA8FFFFFF),
        ],
        stops: [0, 0.36, 0.72, 1],
      ).createShader(bounds);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        bounds.deflate(2.7),
        Radius.circular(radius - 2.7),
      ),
      innerRim,
    );

    final rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white,
          Color(0xEBFFFFFF),
          Color(0x80C0B4A7),
          Colors.white,
        ],
        stops: [0, 0.26, 0.68, 1],
      ).createShader(bounds);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        bounds.deflate(0.875),
        Radius.circular(radius - 0.875),
      ),
      rim,
    );
  }

  @override
  bool shouldRepaint(covariant _GlassRim oldDelegate) =>
      oldDelegate.radius != radius;
}
