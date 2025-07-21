import 'package:flutter/material.dart';

class ThreeDCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  const ThreeDCard({
    super.key,
    required this.child,
    this.margin,
    this.padding,
    this.color,
    this.borderRadius,
    this.onTap,
  });

  @override
  State<ThreeDCard> createState() => _ThreeDCardState();
}

class _ThreeDCardState extends State<ThreeDCard> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) {
        _setPressed(false);
        if (widget.onTap != null) widget.onTap!();
      },
      onTapCancel: () => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        margin: widget.margin,
        padding: widget.padding,
        transform: Matrix4.identity()
          ..scale(_isPressed ? 0.97 : 1.0)
          ..translate(0.0, _isPressed ? 4.0 : 0.0),
        decoration: BoxDecoration(
          color: widget.color ?? const Color(0xFF232A3A),
          borderRadius: widget.borderRadius ?? BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isPressed ? 0.08 : 0.18),
              blurRadius: _isPressed ? 4 : 16,
              offset: Offset(0, _isPressed ? 2 : 8),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
} 