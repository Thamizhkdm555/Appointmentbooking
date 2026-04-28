import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../widgets/hero_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/dept_section.dart';
import '../widgets/doctors_section.dart';
import '../widgets/about_section.dart';
import '../widgets/footer_section.dart';

/// SmoothScrollLayout: 3-layer parallax via ScrollController.
/// - Background blobs: 0.3x speed (slow drift)
/// - Content: 1.0x (normal scroll)
/// - DoctorsSection: 1.2x (floats up faster — passed as scrollOffset * 1.2)
/// RepaintBoundary on each layer for 60fps isolated repaints.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _sc = ScrollController();
  double _offset = 0;

  @override
  void initState() {
    super.initState();
    _sc.addListener(_onScroll);
  }

  void _onScroll() {
    if (mounted) setState(() => _offset = _sc.offset);
  }

  @override
  void dispose() {
    _sc.removeListener(_onScroll);
    _sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── LAYER 1: Deep background blobs (0.3x speed) ──────────
          RepaintBoundary(child: _buildBlobs()),

          // ── LAYER 2: Main scroll content (1.0x speed) ────────────
          SingleChildScrollView(
            controller: _sc,
            physics: const BouncingScrollPhysics(),
            child: RepaintBoundary(
              child: Column(
                children: [
                  // Hero: parallax handled internally
                  HeroSection(scrollOffset: _offset),
                  const StatsSection(),
                  const DeptSection(),
                  RepaintBoundary(
                    child: DoctorsSection(scrollOffset: _offset),
                  ),
                  const AboutSection(),
                  const FooterSection(),
                ],
              ),
            ),
          ),

          // ── STICKY HEADER (always on top) ────────────────────────
          Positioned(
            top: 0, left: 0, right: 0,
            child: RepaintBoundary(child: _buildNav()),
          ),
        ],
      ),
    );
  }

  Widget _buildNav() {
    final w = MediaQuery.of(context).size.width;
    final scrolled = _offset > 80;
    final textColor = scrolled ? AppColors.textHeading : Colors.white;
    final borderColor = scrolled
        ? AppColors.textHeading.withOpacity(0.15)
        : Colors.white.withOpacity(0.3);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.symmetric(
          horizontal: w > 900 ? 50 : 24, vertical: scrolled ? 14 : 24),
      decoration: BoxDecoration(
        color: scrolled ? Colors.white.withOpacity(0.95) : Colors.transparent,
        boxShadow: scrolled
            ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20)]
            : [],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'asset/logo.png',
            height: 44,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => Text('SRMC',
                style: GoogleFonts.montserrat(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: textColor)),
          ),
          if (w > 900)
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _navLink('Departments', textColor),
                  _navLink('Specialists', textColor),
                  _navLink('About', textColor),
                  const SizedBox(width: 24),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text('Book Now',
                        style: GoogleFonts.montserrat(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                            letterSpacing: 1)),
                  ),
                ],
              ),
            )
          else
            Icon(Icons.menu, color: textColor),
        ],
      ),
    );
  }

  Widget _navLink(String t, Color color) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(t,
            style: GoogleFonts.montserrat(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color.withOpacity(0.7),
                letterSpacing: 1)),
      );

  /// Background blobs — 0.3x parallax speed, completely isolated repaint
  Widget _buildBlobs() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Transform.translate(
          offset: Offset(0, -_offset * 0.3),
          child: Stack(
            children: [
              _blob(AppColors.blobPink, 500, top: 0.10, left: 0.02),
              _blob(AppColors.blobTeal, 420, top: 0.03, right: 0.08),
              _blob(AppColors.blobPurple, 360, bottom: 0.25, left: 0.28),
              _blob(AppColors.blobOrange, 400, top: 0.38, right: 0.0),
              _blob(AppColors.blobBlue, 300, bottom: 0.08, right: 0.18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blob(Color color, double size, {double? top, double? bottom, double? left, double? right}) {
    return Positioned(
      top: top != null ? MediaQuery.of(context).size.height * top : null,
      bottom: bottom != null ? MediaQuery.of(context).size.height * bottom : null,
      left: left != null ? MediaQuery.of(context).size.width * left : null,
      right: right != null ? MediaQuery.of(context).size.width * right : null,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
              colors: [color.withOpacity(0.45), color.withOpacity(0)]),
        ),
      ),
    );
  }
}
