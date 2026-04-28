import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../core/theme/app_colors.dart';

class ParallaxDepartments extends StatelessWidget {
  final double scrollOffset;
  const ParallaxDepartments({super.key, required this.scrollOffset});

  static const _departments = ['CARDIOLOGY', 'NEPHROLOGY', 'NEUROLOGY', 'ORTHOPEDICS', 'DERMATOLOGY', 'PEDIATRICS'];

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    final hPad = isDesk ? 80.0 : 20.0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('DEPARTMENTS', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 4)),
          const SizedBox(height: 48),
          ...List.generate(_departments.length, (i) => _RevealDept(
            index: i,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.textHeading.withOpacity(0.05)))),
              child: Text(_departments[i],
                  style: GoogleFonts.montserrat(fontSize: isDesk ? 72 : 36, fontWeight: FontWeight.w900, color: AppColors.textHeading.withOpacity(0.06), letterSpacing: isDesk ? 8 : 3)),
            ),
          )),
        ],
      ),
    );
  }
}

class _RevealDept extends StatefulWidget {
  final int index;
  final Widget child;
  const _RevealDept({required this.index, required this.child});
  @override
  State<_RevealDept> createState() => _RevealDeptState();
}

class _RevealDeptState extends State<_RevealDept> {
  bool _visible = false;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('dept-${widget.index}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.1 && !_visible) setState(() => _visible = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _visible ? 1.0 : 0.0),
        duration: Duration(milliseconds: 800 + widget.index * 100),
        curve: Curves.easeOutCubic,
        builder: (_, val, child) => ClipRect(
          child: Align(alignment: Alignment.bottomLeft, heightFactor: val.clamp(0.01, 1.0),
            child: Transform.translate(offset: Offset(0, 40 * (1 - val)),
              child: Opacity(opacity: val.clamp(0, 1), child: child)))),
        child: widget.child,
      ),
    );
  }
}
