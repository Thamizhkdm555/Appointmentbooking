import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../data/mock_data.dart';
import '../core/theme/app_colors.dart';
import 'slot_booking_section.dart';

class DoctorGrid extends StatefulWidget {
  final double scrollOffset;
  const DoctorGrid({super.key, required this.scrollOffset});

  @override
  State<DoctorGrid> createState() => _DoctorGridState();
}

class _DoctorGridState extends State<DoctorGrid> {
  String? selectedDoctorId;

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 80.0 : 20.0;
    final foregroundShift = -widget.scrollOffset * 0.06;

    return Transform.translate(
      offset: Offset(0, foregroundShift),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SPECIALISTS', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 4)),
            const SizedBox(height: 16),
            Text('Our Doctors', style: GoogleFonts.montserrat(fontSize: isDesk ? 52 : 32, fontWeight: FontWeight.w800, color: AppColors.textHeading)),
            const SizedBox(height: 48),
            Wrap(
              spacing: 20, runSpacing: 20,
              children: List.generate(mockDoctors.length, (i) {
                final doc = mockDoctors[i];
                final sel = selectedDoctorId == doc.id;
                return _RevealCard(index: i, child: SizedBox(
                  width: isDesk ? (MediaQuery.of(context).size.width - hPad * 2 - 40) / 3 : double.infinity,
                  child: Column(children: [
                    _DoctorTile(
                      name: doc.name, specialty: doc.specialty, experience: doc.experience,
                      rating: doc.rating, imageUrl: doc.imageUrl, isSelected: sel,
                      onTap: () => setState(() => selectedDoctorId = selectedDoctorId == doc.id ? null : doc.id),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 400), curve: Curves.easeOutCubic,
                      child: sel
                          ? Padding(padding: const EdgeInsets.only(top: 16), child: SlotBookingSection(doctor: doc))
                          : const SizedBox.shrink(),
                    ),
                  ]),
                ));
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _RevealCard extends StatefulWidget {
  final int index;
  final Widget child;
  const _RevealCard({required this.index, required this.child});
  @override
  State<_RevealCard> createState() => _RevealCardState();
}

class _RevealCardState extends State<_RevealCard> {
  bool _visible = false;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('doc-grid-${widget.index}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1 && !_visible) setState(() => _visible = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _visible ? 1.0 : 0.0),
        duration: Duration(milliseconds: 600 + widget.index * 100),
        curve: Curves.easeOutCubic,
        builder: (_, val, child) => Transform.translate(
          offset: Offset(0, 50 * (1 - val)),
          child: Opacity(opacity: val.clamp(0, 1), child: child)),
        child: widget.child,
      ),
    );
  }
}

class _DoctorTile extends StatefulWidget {
  final String name, specialty, experience, imageUrl;
  final double rating;
  final bool isSelected;
  final VoidCallback onTap;
  const _DoctorTile({required this.name, required this.specialty, required this.experience, required this.imageUrl, required this.rating, required this.isSelected, required this.onTap});
  @override
  State<_DoctorTile> createState() => _DoctorTileState();
}

class _DoctorTileState extends State<_DoctorTile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: widget.isSelected ? AppColors.primary : AppColors.grey,
              width: widget.isSelected ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200, width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                    image: NetworkImage(widget.imageUrl), fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            Text(widget.name,
                style: GoogleFonts.montserrat(
                    fontSize: 20, fontWeight: FontWeight.w800,
                    color: AppColors.textHeading)),
            const SizedBox(height: 6),
            Text(widget.specialty.toUpperCase(),
                style: GoogleFonts.montserrat(
                    fontSize: 11, fontWeight: FontWeight.w700,
                    color: AppColors.primary, letterSpacing: 2)),
            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
              const SizedBox(width: 4),
              Text('${widget.rating}',
                  style: GoogleFonts.montserrat(
                      fontSize: 13, fontWeight: FontWeight.w600,
                      color: AppColors.textHeading)),
              const SizedBox(width: 16),
              Text(widget.experience,
                  style: GoogleFonts.montserrat(
                      fontSize: 12,
                      color: AppColors.textBody.withOpacity(0.4))),
            ]),
          ],
        ),
      ),
    );
  }
}
