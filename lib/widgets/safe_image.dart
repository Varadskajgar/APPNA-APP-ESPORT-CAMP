import 'package:flutter/material.dart';
import '../theme.dart';

class SafeImage extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? fallback;

  const SafeImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
      ),
    );
  }

  Widget _buildFallback() {
    if (fallback != null) {
      return fallback!;
    }
    
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: AppGradients.cardGradient,
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
      ),
      child: Center(
        child: Icon(
          Icons.image,
          color: AppColors.textSecondary,
          size: (((width != null && width!.isFinite && width! > 0) ? width! : 60) * 0.3),
        ),
      ),
    );
  }
} 