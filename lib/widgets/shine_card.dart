import 'package:flutter/material.dart';
import 'dart:math' as Math;

class ShineCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final Duration duration;
  final bool animateOnHover;
  final double shineWidthFactor;

  const ShineCard({
    super.key,
    required this.child,
    this.borderRadius = 18,
    this.duration = const Duration(seconds: 2),
    this.animateOnHover = true,
    this.shineWidthFactor = 0.15,
  });

  @override
  State<ShineCard> createState() => _ShineCardState();
}

class _ShineCardState extends State<ShineCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    if (!widget.animateOnHover) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onEnter(PointerEvent event) {
    if (widget.animateOnHover) {
      setState(() => _hovering = true);
      _controller.forward(from: 0);
    }
  }

  void _onExit(PointerEvent event) {
    if (widget.animateOnHover) {
      setState(() => _hovering = false);
      _controller.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onExit: _onExit,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final shinePosition = _controller.value; // 0 to 1
          return Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: widget.child,
              ),
              if (_hovering || !widget.animateOnHover)
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _ShinePainter(
                        shinePosition,
                        widget.borderRadius,
                        widget.shineWidthFactor,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ShinePainter extends CustomPainter {
  final double position;
  final double borderRadius;
  final double shineWidthFactor;

  _ShinePainter(this.position, this.borderRadius, this.shineWidthFactor);

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final shineLength = Math.sqrt(width * width + height * height);
    final shineWidth = width * shineWidthFactor;

    // Calculate the center of the shine line as it moves from top-left to bottom-right
    final start = Offset(-shineLength / 2, -shineLength / 2);
    final end = Offset(width + shineLength / 2, height + shineLength / 2);
    final center = Offset.lerp(start, end, position)!;

    final rect = Rect.fromCenter(center: center, width: shineWidth, height: shineLength);
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.white.withOpacity(0.0),
        Colors.white.withOpacity(0.35),
        Colors.white.withOpacity(0.0),
      ],
      stops: [0.0, 0.5, 1.0],
      transform: GradientRotation(Math.pi / 4), // 45 degrees
    );

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, width, height),
      Radius.circular(borderRadius),
    );
    canvas.save();
    canvas.clipRRect(rrect);
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..blendMode = BlendMode.lighten;
    canvas.drawRect(rect, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ShinePainter oldDelegate) =>
      oldDelegate.position != position ||
      oldDelegate.shineWidthFactor != shineWidthFactor;
} 