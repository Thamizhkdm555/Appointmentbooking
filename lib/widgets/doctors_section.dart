import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../data/mock_data.dart';
import '../core/theme/app_colors.dart';
import 'animated_parallax_card.dart';
import 'slot_booking_section.dart';

/// Foreground doctor grid — moves at 1.2x scroll speed (passed in via scrollOffset).
/// Each card is wrapped in RepaintBoundary for 60fps independent repaints.
class DoctorsSection extends StatefulWidget {
  final double scrollOffset;
  const DoctorsSection({super.key, required this.scrollOffset});

  @override
  State<DoctorsSection> createState() => _DoctorsSectionState();
}

class _DoctorsSectionState extends State<DoctorsSection> {
  String? selectedId;

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 50.0 : 24.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FastReveal(
            child: Text('LEADING SPECIALISTS',
                style: GoogleFonts.montserrat(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 4,
                    color: AppColors.neon)),
          ),
          const SizedBox(height: 16),
          _FastReveal(
            delay: 1,
            child: Text('Our Doctors',
                style: GoogleFonts.montserrat(
                    fontSize: isDesk ? 52 : 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textHeading)),
          ),
          const SizedBox(height: 60),
          // Grid layout using Wrap
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: List.generate(mockDoctors.length, (i) {
              final doc = mockDoctors[i];
              final sel = selectedId == doc.id;
              // Safe initials extraction
              final raw = doc.name.replaceAll('Dr. ', '').split(' ');
              final initials = raw.length >= 2
                  ? '${raw[0][0]}${raw[1][0]}'
                  : raw[0][0].toString() * 2;

              return _FastReveal(
                delay: i + 2,
                child: SizedBox(
                  width: isDesk
                      ? (MediaQuery.of(context).size.width - hPad * 2 - 48) / 3
                      : double.infinity,
                  child: Column(
                    children: [
                      // 3D tilt card — RepaintBoundary inside AnimatedParallaxCard
                      AnimatedParallaxCard(
                        initials: initials,
                        dept: doc.specialty,
                        name: doc.name,
                        title: '${doc.experience} Experience',
                        isSelected: sel,
                        onTap: () => setState(() =>
                            selectedId = selectedId == doc.id ? null : doc.id),
                      ),
                      // Booking section expands inline
                      AnimatedSize(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.fastOutSlowIn,
                        child: sel
                            ? Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: SlotBookingSection(doctor: doc))
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Fast reveal — 400ms, fastOutSlowIn (snappier than before).
class _FastReveal extends StatefulWidget {
  final Widget child;
  final int delay;
  const _FastReveal({required this.child, this.delay = 0});

  @override
  State<_FastReveal> createState() => _FastRevealState();
}

class _FastRevealState extends State<_FastReveal> {
  bool _v = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('dr-rv-${widget.delay}-${widget.hashCode}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.05 && !_v) setState(() => _v = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _v ? 1.0 : 0.0),
        duration: Duration(milliseconds: 400 + widget.delay * 60),
        curve: Curves.fastOutSlowIn,
        builder: (_, val, child) => Transform.translate(
          offset: Offset(0, 40 * (1 - val)),
          child: Opacity(opacity: val.clamp(0, 1), child: child),
        ),
        child: widget.child,
      ),
    );
  }
}
