import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/doctor_model.dart';
import '../core/theme/app_colors.dart';
import '../data/mock_data.dart';

class SlotBookingSection extends StatefulWidget {
  final Doctor doctor;
  const SlotBookingSection({super.key, required this.doctor});

  @override
  State<SlotBookingSection> createState() => _SlotBookingSectionState();
}

class _SlotBookingSectionState extends State<SlotBookingSection> {
  DateTime selectedDate = DateTime.now();
  String? selectedSlot;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SELECT SCHEDULE',
              style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 3, color: AppColors.neon)),
          const SizedBox(height: 20),
          _datePicker(),
          const SizedBox(height: 28),
          Text('AVAILABLE SLOTS',
              style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 3, color: AppColors.textBody.withOpacity(0.3))),
          const SizedBox(height: 14),
          _timeGrid(),
          const SizedBox(height: 28),
          _bookBtn(),
        ],
      ),
    );
  }

  Widget _datePicker() => SizedBox(
    height: 85,
    child: ListView.builder(
      scrollDirection: Axis.horizontal, itemCount: 14,
      itemBuilder: (_, i) {
        final d = DateTime.now().add(Duration(days: i));
        final sel = d.day == selectedDate.day && d.month == selectedDate.month && d.year == selectedDate.year;
        return GestureDetector(
          onTap: () => setState(() => selectedDate = d),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200), width: 68,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: sel ? AppColors.neon : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: sel ? null : Border.all(color: AppColors.divider),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(_day(d.weekday),
                  style: GoogleFonts.montserrat(fontSize: 11, color: sel ? Colors.white70 : AppColors.textBody.withOpacity(0.4))),
              const SizedBox(height: 4),
              Text('${d.day}',
                  style: GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.w700, color: sel ? Colors.white : AppColors.textHeading)),
            ]),
          ),
        );
      },
    ),
  );

  Widget _timeGrid() => Wrap(
    spacing: 8, runSpacing: 8,
    children: mockTimeSlots.map((s) {
      final sel = selectedSlot == s.time;
      Color bg, fg;
      if (sel) { bg = AppColors.neon; fg = Colors.white; }
      else if (s.isBooked) { bg = AppColors.surface; fg = AppColors.booked; }
      else { bg = AppColors.available.withOpacity(0.1); fg = AppColors.available; }
      return GestureDetector(
        onTap: s.isBooked ? null : () => setState(() => selectedSlot = s.time),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8),
            border: s.isBooked ? Border.all(color: AppColors.divider) : null),
          child: Text(s.time, style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
        ),
      );
    }).toList(),
  );

  Widget _bookBtn() => SizedBox(
    width: double.infinity, height: 52,
    child: ElevatedButton(
      onPressed: selectedSlot == null ? null : () =>
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Appointment Booked!'))),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.neon, foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.divider,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text('CONFIRM BOOKING',
          style: GoogleFonts.montserrat(fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 2)),
    ),
  );

  String _day(int w) => const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][w - 1];
}
