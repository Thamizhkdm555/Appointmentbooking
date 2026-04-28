import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class ParallaxHero extends StatelessWidget {
  final double scrollOffset;
  const ParallaxHero({super.key, required this.scrollOffset});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;
    final isDesk = w > 900;

    if (!isDesk) return _mobile();

    return SizedBox(
      height: h * 0.85,
      child: Row(children: [
        Expanded(child: _textSide(isDesk)),
        Expanded(child: _imageSide()),
      ]),
    );
  }

  Widget _textSide(bool isDesk) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isDesk ? 60 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('SRI RAMACHANDRA MEDICAL CENTRE',
              style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 4)),
          const SizedBox(height: 24),
          Text('SRMC',
              style: GoogleFonts.montserrat(fontSize: isDesk ? 110 : 60, fontWeight: FontWeight.w900, color: AppColors.textHeading, height: 0.85, letterSpacing: -3)),
          Text('CARE.',
              style: GoogleFonts.montserrat(fontSize: isDesk ? 110 : 60, fontWeight: FontWeight.w900, color: AppColors.primary, height: 0.85, letterSpacing: -3)),
          const SizedBox(height: 36),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Text('World-class specialists. Modern diagnostics.\nPersonalized care — all under one roof.',
                style: GoogleFonts.montserrat(fontSize: 17, color: AppColors.textBody.withOpacity(0.6), height: 1.7)),
          ),
          const SizedBox(height: 48),
          Row(children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 22),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 8, shadowColor: AppColors.primary.withOpacity(0.3),
              ),
              child: Text('Book a Slot', style: GoogleFonts.montserrat(fontWeight: FontWeight.w800, fontSize: 15)),
            ),
            const SizedBox(width: 20),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary.withOpacity(0.3), width: 2),
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 22),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: Text('Our Doctors', style: GoogleFonts.montserrat(fontWeight: FontWeight.w600, fontSize: 15)),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _imageSide() {
    final shift = scrollOffset * 0.15;
    return Transform.translate(
      offset: Offset(0, shift),
      child: Container(
        margin: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&q=80&w=1000'),
            fit: BoxFit.cover,
          ),
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.1), blurRadius: 60, offset: const Offset(0, 20))],
        ),
      ),
    );
  }

  Widget _mobile() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SRI RAMACHANDRA', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 3)),
          const SizedBox(height: 12),
          Text('SRMC\nCARE.', style: GoogleFonts.montserrat(fontSize: 48, fontWeight: FontWeight.w900, color: AppColors.textHeading, height: 0.95)),
          const SizedBox(height: 20),
          Text('World-class specialists under one roof.', style: GoogleFonts.montserrat(fontSize: 15, color: AppColors.textBody.withOpacity(0.5))),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            ),
            child: Text('Book a Slot', style: GoogleFonts.montserrat(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
