import 'package:flutter/material.dart';

class Tournament3DCard extends StatefulWidget {
  final Widget child;
  final String? imageUrl;
  final VoidCallback? onTap;
  const Tournament3DCard({
    super.key,
    required this.child,
    this.imageUrl,
    this.onTap,
  });

  @override
  State<Tournament3DCard> createState() => _Tournament3DCardState();
}

class _Tournament3DCardState extends State<Tournament3DCard> {
  double _tilt = 0.0;
  bool _isPressed = false;

  void _onPointerDown(_) => setState(() => _isPressed = true);
  void _onPointerUp(_) => setState(() => _isPressed = false);

  void _onHover(PointerEvent event) {
    final size = context.size ?? Size.zero;
    final x = event.localPosition.dx;
    final dx = (x - size.width / 2) / (size.width / 2);
    setState(() {
      _tilt = dx * 0.1;
    });
  }

  void _onExit(PointerEvent event) {
    setState(() {
      _tilt = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(_isPressed ? 0.08 : 0.18),
            blurRadius: _isPressed ? 4 : 16,
            offset: Offset(0, _isPressed ? 2 : 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (widget.imageUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(widget.imageUrl!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.2),
                        Colors.transparent,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
          // Glossy overlay
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.25),
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.7],
                  ),
                ),
              ),
            ),
          ),
          // Card content
          Positioned.fill(
            child: widget.child,
          ),
        ],
      ),
    );

    final transformedCard = Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(_isPressed ? 0.12 : 0.0)
        ..rotateY(_tilt),
      child: card,
    );

    return Listener(
      onPointerDown: _onPointerDown,
      onPointerUp: _onPointerUp,
      child: MouseRegion(
        onHover: _onHover,
        onExit: _onExit,
        child: GestureDetector(
          onTap: widget.onTap,
          child: transformedCard,
        ),
      ),
    );
  }
} 