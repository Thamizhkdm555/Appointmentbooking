import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../core/theme/app_colors.dart';

class HeroSection extends StatefulWidget {
  final double scrollOffset;
  const HeroSection({super.key, required this.scrollOffset});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  late VideoPlayerController _videoCtrl;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();
    _videoCtrl = VideoPlayerController.asset('asset/MEDICAL-CENTRE-2.mp4')
      ..setLooping(true)
      ..setVolume(0)
      ..initialize().then((_) {
        setState(() => _videoReady = true);
        _videoCtrl.play();
      });
  }

  @override
  void dispose() {
    _videoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;
    final isDesk = w > 900;
    final progress = (widget.scrollOffset / h).clamp(0.0, 1.0);
    final opacity = (1.0 - progress * 1.5).clamp(0.0, 1.0);
    final yMove = widget.scrollOffset * 0.5;

    return SizedBox(
      height: h,
      child: Stack(
        children: [
          // === BACKGROUND VIDEO (fills entire hero, 20% parallax) ===
          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, widget.scrollOffset * 0.2),
              child: _videoReady
                  ? FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _videoCtrl.value.size.width,
                        height: _videoCtrl.value.size.height,
                        child: VideoPlayer(_videoCtrl),
                      ),
                    )
                  : Image.asset(
                      'asset/udayarbuilding.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          // Dark overlay gradient for text readability
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.black.withOpacity(0.6),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),
          // === HERO CONTENT (fades + moves up on scroll) ===
          Center(
            child: Transform.translate(
              offset: Offset(0, yMove),
              child: Opacity(
                opacity: opacity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('PURPOSEFULLY PRECISE. SIMPLY EXTRAORDINARY.',
                        style: GoogleFonts.montserrat(
                            fontSize: isDesk ? 16 : 11, fontWeight: FontWeight.w300,
                            letterSpacing: 4, color: Colors.white.withOpacity(0.5))),
                    const SizedBox(height: 24),
                    // Outline stroke text "Healing"
                    Text('Healing',
                        style: GoogleFonts.montserrat(
                            fontSize: isDesk ? 140 : 64, fontWeight: FontWeight.w900,
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 2
                              ..color = Colors.white.withOpacity(0.3),
                            height: 0.92)),
                    Text('Centre',
                        style: GoogleFonts.montserrat(
                            fontSize: isDesk ? 140 : 64, fontWeight: FontWeight.w900,
                            color: AppColors.neon, height: 0.92)),
                    const SizedBox(height: 30),
                    Text('Sri Ramachandra Medical Centre — World-Class Healthcare',
                        style: GoogleFonts.montserrat(
                            fontSize: isDesk ? 15 : 12, fontWeight: FontWeight.w400,
                            letterSpacing: 2, color: Colors.white.withOpacity(0.4))),
                    const SizedBox(height: 50),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 18),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Explore Departments',
                                style: GoogleFonts.montserrat(
                                    fontSize: 14, fontWeight: FontWeight.w600,
                                    letterSpacing: 2, color: Colors.white)),
                            const SizedBox(width: 12),
                            const Text('→', style: TextStyle(fontSize: 18, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // === BUILDING IMAGE STRIP (bottom, with parallax offset) ===
          if (isDesk)
            Positioned(
              bottom: 0,
              left: 0, right: 0,
              child: Transform.translate(
                offset: Offset(0, widget.scrollOffset * 0.1),
                child: Container(
                  height: 200,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'asset/udayarbuilding.jpg',
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        errorBuilder: (_, __, ___) => Container(color: const Color(0xFF0D47A1)),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          // Scroll hint
          Positioned(
            bottom: isDesk ? 220 : 40,
            left: 0, right: 0,
            child: Opacity(
              opacity: (1.0 - progress * 3).clamp(0.0, 0.4),
              child: Column(
                children: [
                  Text('SCROLL', style: GoogleFonts.montserrat(fontSize: 10, letterSpacing: 3, color: Colors.white)),
                  const SizedBox(height: 8),
                  Container(width: 1, height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.white.withOpacity(0.3), Colors.transparent],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
