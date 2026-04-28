import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

/// High-performance 3D tilt card with MouseRegion.
/// Wrapped in RepaintBoundary so hover repaints are fully isolated.
class AnimatedParallaxCard extends StatefulWidget {
  final String initials;
  final String dept;
  final String name;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const AnimatedParallaxCard({
    super.key,
    required this.initials,
    required this.dept,
    required this.name,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<AnimatedParallaxCard> createState() => _AnimatedParallaxCardState();
}

class _AnimatedParallaxCardState extends State<AnimatedParallaxCard> {
  // Tilt angles in radians — small values for subtle effect
  double _tiltX = 0;
  double _tiltY = 0;
  bool _hovered = false;

  /// Build the 3D perspective Matrix4 from tilt angles.
  Matrix4 _buildTiltMatrix() {
    final m = Matrix4.identity()
      ..setEntry(3, 2, 0.001) // perspective
      ..rotateX(_tiltX)
      ..rotateY(_tiltY);
    return m;
  }

  void _onHover(PointerEvent event, Size cardSize) {
    // Map local pointer position to [-1, 1] range
    final dx = (event.localPosition.dx / cardSize.width - 0.5) * 2;
    final dy = (event.localPosition.dy / cardSize.height - 0.5) * 2;
    setState(() {
      // Max tilt ±8 degrees
      _tiltY = dx * 0.14;
      _tiltX = -dy * 0.10;
    });
  }

  void _resetTilt() {
    setState(() {
      _tiltX = 0;
      _tiltY = 0;
      _hovered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // RepaintBoundary isolates this card's repaints from rest of tree
    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Listener(
            onPointerMove: (e) {
              if (_hovered) _onHover(e, constraints.biggest);
            },
            child: MouseRegion(
              onEnter: (_) => setState(() => _hovered = true),
              onExit: (_) => _resetTilt(),
              child: GestureDetector(
                onTap: widget.onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  transform: _buildTiltMatrix(),
                  transformAlignment: Alignment.center,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: _hovered
                        ? Colors.white
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: widget.isSelected
                        ? Border.all(color: AppColors.neon, width: 2)
                        : Border.all(color: AppColors.divider),
                    boxShadow: _hovered
                        ? [
                            BoxShadow(
                              color: AppColors.neon.withOpacity(0.12),
                              blurRadius: 30,
                              offset: const Offset(0, 12),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top accent bar — widthFactor animates 0→1 (no infinity)
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: _hovered ? 1.0 : 0.0),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        builder: (_, val, __) => FractionallySizedBox(
                          widthFactor: val,
                          alignment: Alignment.centerLeft,
                          child: Container(
                            height: 3,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [AppColors.neon, AppColors.neon.withOpacity(0.4)],
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Avatar
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        transform: Matrix4.identity()
                          ..translate(0.0, _hovered ? -4.0 : 0.0),
                        child: Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [AppColors.neon, AppColors.neon.withOpacity(0.5)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              widget.initials,
                              style: GoogleFonts.montserrat(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        widget.dept.toUpperCase(),
                        style: GoogleFonts.montserrat(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 4,
                            color: AppColors.neon),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.name,
                        style: GoogleFonts.montserrat(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textHeading),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.title,
                        style: GoogleFonts.montserrat(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textBody.withOpacity(0.4),
                            height: 1.6),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
