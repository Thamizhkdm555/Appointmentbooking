import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: w > 1000 ? 60 : 20, vertical: 24),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset('asset/logo.png', height: 45, fit: BoxFit.contain),
          if (w > 1000)
            Row(children: [
              _link('Consult'),
              _link('Lab Report'),
              _link('Health Check'),
              const SizedBox(width: 28),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: Text('Book Appointment',
                    style: GoogleFonts.montserrat(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
              ),
            ])
          else
            IconButton(icon: const Icon(Icons.menu_rounded, color: AppColors.primary, size: 28), onPressed: () {}),
        ],
      ),
    );
  }

  Widget _link(String t) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Text(t, style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textBody)),
  );
}
