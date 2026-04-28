import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../data/mock_data.dart';
import '../core/theme/app_colors.dart';
import 'slot_booking_section.dart';

class DoctorListView extends StatefulWidget {
  const DoctorListView({super.key});

  @override
  State<DoctorListView> createState() => _DoctorListViewState();
}

class _DoctorListViewState extends State<DoctorListView> {
  String? selectedDoctorId;

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 80.0 : 20.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: Text('Our Specialists',
                style: GoogleFonts.montserrat(
                    fontSize: isDesk ? 48 : 32,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textHeading)),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: hPad),
            child: Text('Sri Ramachandra Medical Centre',
                style: GoogleFonts.poppins(fontSize: 15, color: AppColors.textBody.withOpacity(0.4))),
          ),
          const SizedBox(height: 48),
          // Thin top divider
          Container(margin: EdgeInsets.symmetric(horizontal: hPad), height: 1, color: AppColors.grey),
          // Doctor rows
          ...List.generate(mockDoctors.length, (i) {
            final doc = mockDoctors[i];
            final sel = selectedDoctorId == doc.id;
            return Column(children: [
              _RevealRow(
                index: i,
                child: _DoctorRow(
                  name: doc.name,
                  specialty: doc.specialty,
                  experience: doc.experience,
                  rating: doc.rating,
                  imageUrl: doc.imageUrl,
                  isSelected: sel,
                  onTap: () => setState(() =>
                      selectedDoctorId = selectedDoctorId == doc.id ? null : doc.id),
                ),
              ),
              // Divider
              Container(margin: EdgeInsets.symmetric(horizontal: hPad), height: 1, color: AppColors.grey),
              // Slot booking expansion
              AnimatedSize(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                child: sel
                    ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 16),
                        child: SlotBookingSection(doctor: doc))
                    : const SizedBox.shrink(),
              ),
            ]);
          }),
        ],
      ),
    );
  }
}

// ─── Scroll-triggered reveal ─────────────────────────────────
class _RevealRow extends StatefulWidget {
  final int index;
  final Widget child;
  const _RevealRow({required this.index, required this.child});

  @override
  State<_RevealRow> createState() => _RevealRowState();
}

class _RevealRowState extends State<_RevealRow> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('reveal-${widget.index}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.15 && !_visible) setState(() => _visible = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _visible ? 1.0 : 0.0),
        duration: Duration(milliseconds: 600 + widget.index * 80),
        curve: Curves.easeOutCubic,
        builder: (_, val, child) => ClipRect(
          child: Align(
            alignment: Alignment.bottomLeft,
            heightFactor: val.clamp(0.01, 1.0),
            child: Transform.translate(
              offset: Offset(0, 30 * (1 - val)),
              child: Opacity(opacity: val.clamp(0, 1), child: child),
            ),
          ),
        ),
        child: widget.child,
      ),
    );
  }
}

// ─── Single doctor row ───────────────────────────────────────
class _DoctorRow extends StatefulWidget {
  final String name, specialty, experience, imageUrl;
  final double rating;
  final bool isSelected;
  final VoidCallback onTap;

  const _DoctorRow({
    required this.name, required this.specialty, required this.experience,
    required this.imageUrl, required this.rating, required this.isSelected, required this.onTap,
  });

  @override
  State<_DoctorRow> createState() => _DoctorRowState();
}

class _DoctorRowState extends State<_DoctorRow> {
  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 80.0 : 20.0;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 28, horizontal: hPad),
        color: Colors.transparent,
        child: Row(
          children: [
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                image: DecorationImage(
                    image: NetworkImage(widget.imageUrl), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.name,
                      style: GoogleFonts.montserrat(
                          fontSize: isDesk ? 22 : 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textHeading)),
                  const SizedBox(height: 4),
                  Text(widget.specialty,
                      style: GoogleFonts.montserrat(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary)),
                ],
              ),
            ),
            if (isDesk) ...[
              Text(widget.experience,
                  style: GoogleFonts.montserrat(
                      fontSize: 13,
                      color: AppColors.textBody.withOpacity(0.4))),
              const SizedBox(width: 32),
              Icon(Icons.star_rounded, size: 16, color: Colors.amber.shade700),
              const SizedBox(width: 4),
              Text('${widget.rating}',
                  style: GoogleFonts.montserrat(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textHeading)),
              const SizedBox(width: 32),
            ],
            AnimatedRotation(
              duration: const Duration(milliseconds: 250),
              turns: widget.isSelected ? 0.25 : 0,
              child: Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: AppColors.textBody.withOpacity(0.3)),
            ),
          ],
        ),
      ),
    );
  }
}
