import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../core/theme/app_colors.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});
  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  bool _v = false;

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    return VisibilityDetector(
      key: const Key('about-section'),
      onVisibilityChanged: (info) { if (info.visibleFraction > 0.1 && !_v) setState(() => _v = true); },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _v ? 1.0 : 0.0),
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeOutCubic,
        builder: (_, val, child) => Transform.translate(
          offset: Offset(0, 60 * (1 - val)),
          child: Opacity(opacity: val.clamp(0, 1), child: child)),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: isDesk ? 50 : 24, vertical: 120),
          child: isDesk
              ? Row(
                  children: [
                    // Building image
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'asset/udayarbuilding.jpg',
                          height: 500, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 500,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF1565C0), Color(0xFF1976D2)],
                                begin: Alignment.topLeft, end: Alignment.bottomRight,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 60),
                    // Text
                    Expanded(child: _textContent(isDesk)),
                  ],
                )
              : Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'asset/udayarbuilding.jpg',
                        height: 280, width: double.infinity, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 280,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF1565C0), Color(0xFF1976D2)],
                              begin: Alignment.topLeft, end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    _textContent(isDesk),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _textContent(bool isDesk) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('ABOUT SRMC',
            style: GoogleFonts.montserrat(
                fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 4, color: AppColors.neon)),
        const SizedBox(height: 24),
        RichText(
          text: TextSpan(
            style: GoogleFonts.montserrat(
                fontSize: isDesk ? 42 : 28, fontWeight: FontWeight.w300,
                color: AppColors.textHeading, height: 1.3),
            children: [
              const TextSpan(text: 'Where '),
              TextSpan(text: 'compassion',
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w900, color: AppColors.neon)),
              const TextSpan(text: ' meets cutting-edge '),
              TextSpan(text: 'medicine',
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w900, color: AppColors.neon)),
            ],
          ),
        ),
        const SizedBox(height: 30),
        Text(
          'Sri Ramachandra Medical Centre has been a beacon of healthcare excellence in Chennai for over four decades, combining world-class clinical expertise with a deeply human approach to healing.',
          style: GoogleFonts.montserrat(
              fontSize: 15, fontWeight: FontWeight.w400,
              color: AppColors.textBody.withOpacity(0.5), height: 1.8),
        ),
        const SizedBox(height: 40),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.neon,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text('Learn More',
              style: GoogleFonts.montserrat(
                  color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
        ),
      ],
    );
  }
}
