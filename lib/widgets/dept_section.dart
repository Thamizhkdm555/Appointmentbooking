import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../core/theme/app_colors.dart';

class DeptSection extends StatelessWidget {
  const DeptSection({super.key});

  static const _depts = [
    ('Cardiology', '01'), ('Nephrology', '02'), ('Neurology', '03'),
    ('Orthopaedics', '04'), ('Oncology', '05'), ('Gastroenterology', '06'), ('Pulmonology', '07'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 50.0 : 24.0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 160),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Reveal(child: Text('CENTRES OF EXCELLENCE',
              style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 4, color: AppColors.neon))),
          const SizedBox(height: 40),
          ...List.generate(_depts.length, (i) => _Reveal(
            delay: i,
            child: _DeptRow(name: _depts[i].$1, num: _depts[i].$2),
          )),
        ],
      ),
    );
  }
}

class _DeptRow extends StatefulWidget {
  final String name, num;
  const _DeptRow({required this.name, required this.num});
  @override
  State<_DeptRow> createState() => _DeptRowState();
}

class _DeptRowState extends State<_DeptRow> {
  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.name,
              style: GoogleFonts.montserrat(
                fontSize: isDesk ? 80 : 36,
                fontWeight: FontWeight.w900,
                letterSpacing: -1,
                height: 1.1,
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 1.5
                  ..color = AppColors.textHeading.withOpacity(0.18),
              )),
          Text(widget.num,
              style: GoogleFonts.montserrat(
                  fontSize: 13, fontWeight: FontWeight.w600,
                  letterSpacing: 2, color: AppColors.textBody.withOpacity(0.2))),
        ],
      ),
    );
  }
}

class _Reveal extends StatefulWidget {
  final Widget child;
  final int delay;
  const _Reveal({required this.child, this.delay = 0});
  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal> {
  bool _v = false;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('dept-rv-${widget.delay}-${widget.hashCode}'),
      onVisibilityChanged: (info) { if (info.visibleFraction > 0.05 && !_v) setState(() => _v = true); },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _v ? 1.0 : 0.0),
        duration: Duration(milliseconds: 400 + widget.delay * 60),
        curve: Curves.fastOutSlowIn,
        builder: (_, val, child) => Transform.translate(
          offset: Offset(0, 40 * (1 - val)),
          child: Opacity(opacity: val.clamp(0, 1), child: child)),
        child: widget.child,
      ),
    );
  }
}
