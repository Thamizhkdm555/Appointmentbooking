import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesk ? 50 : 24, vertical: 40),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: isDesk
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('SRMC — Sri Ramachandra Medical Centre',
                      style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textHeading)),
                  const SizedBox(height: 12),
                  Text('© 2026 All rights reserved. Porur, Chennai.',
                      style: GoogleFonts.montserrat(fontSize: 12, color: AppColors.textBody.withOpacity(0.25))),
                ]),
                Row(children: [
                  _link('Careers'), _link('Research'), _link('Contact'),
                ]),
              ],
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('SRMC', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textHeading)),
              const SizedBox(height: 12),
              Text('© 2026 Porur, Chennai.',
                  style: GoogleFonts.montserrat(fontSize: 12, color: AppColors.textBody.withOpacity(0.25))),
              const SizedBox(height: 20),
              Row(children: [_link('Careers'), _link('Research'), _link('Contact')]),
            ]),
    );
  }

  Widget _link(String t) => Padding(
    padding: const EdgeInsets.only(right: 30),
    child: Text(t.toUpperCase(),
        style: GoogleFonts.montserrat(fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 2, color: AppColors.textBody.withOpacity(0.35))),
  );
}
