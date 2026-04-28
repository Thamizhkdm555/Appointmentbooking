import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class DoctorSearchBar extends StatelessWidget {
  const DoctorSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 800;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isDesk ? 80 : 20),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: isDesk
          ? Row(children: [
              _field('Doctor name…'),
              Container(width: 1, height: 36, color: AppColors.grey),
              _field('Specialty…'),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                child: Text('Search', style: GoogleFonts.montserrat(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ])
          : Column(children: [
              _field('Doctor name…'),
              Divider(color: AppColors.grey),
              _field('Specialty…'),
              const SizedBox(height: 8),
              SizedBox(width: double.infinity, child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text('Search', style: GoogleFonts.montserrat(color: Colors.white, fontWeight: FontWeight.w700))),
              )),
            ]),
    );
  }

  Widget _field(String hint) => Expanded(
    child: TextField(
      style: GoogleFonts.montserrat(color: AppColors.textHeading, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.montserrat(color: AppColors.textBody.withOpacity(0.3)),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      ),
    ),
  );
}
