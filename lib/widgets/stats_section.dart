import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../core/theme/app_colors.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesk = MediaQuery.of(context).size.width > 900;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesk ? 50 : 24, vertical: 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _RevealWidget(child: Text('IN NUMBERS',
              style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 4, color: AppColors.neon))),
          const SizedBox(height: 80),
          isDesk
              ? Row(children: [
                  Expanded(child: _stat('40', 'Years of Excellence', 0)),
                  _divider(),
                  Expanded(child: _stat('64', 'Departments', 1)),
                  _divider(),
                  Expanded(child: _stat('2800', 'Beds Capacity', 2)),
                  _divider(),
                  Expanded(child: _stat('1500', 'Specialists', 3)),
                ])
              : Wrap(spacing: 0, runSpacing: 40,
                  children: [
                    SizedBox(width: MediaQuery.of(context).size.width / 2 - 24,
                      child: _stat('40', 'Years of Excellence', 0)),
                    SizedBox(width: MediaQuery.of(context).size.width / 2 - 24,
                      child: _stat('64', 'Departments', 1)),
                    SizedBox(width: MediaQuery.of(context).size.width / 2 - 24,
                      child: _stat('2800', 'Beds Capacity', 2)),
                    SizedBox(width: MediaQuery.of(context).size.width / 2 - 24,
                      child: _stat('1500', 'Specialists', 3)),
                  ]),
        ],
      ),
    );
  }

  Widget _stat(String num, String label, int i) => _RevealWidget(
    delay: i,
    child: _AnimatedCounter(target: int.parse(num), label: label),
  );

  Widget _divider() => Container(width: 1, height: 100, color: AppColors.divider);
}

class _AnimatedCounter extends StatefulWidget {
  final int target;
  final String label;
  const _AnimatedCounter({required this.target, required this.label});

  @override
  State<_AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<_AnimatedCounter> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _start() {
    if (!_started) { _started = true; _ctrl.forward(); }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('counter-${widget.label}'),
      onVisibilityChanged: (info) { if (info.visibleFraction > 0.5) _start(); },
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) {
          final ease = Curves.easeOutQuart.transform(_ctrl.value);
          final val = (ease * widget.target).round();
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              children: [
                Text('$val+',
                    style: GoogleFonts.montserrat(
                        fontSize: 64, fontWeight: FontWeight.w900, color: AppColors.neon, height: 1)),
                const SizedBox(height: 16),
                Text(widget.label.toUpperCase(),
                    style: GoogleFonts.montserrat(
                        fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 2, color: AppColors.textBody.withOpacity(0.35))),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RevealWidget extends StatefulWidget {
  final Widget child;
  final int delay;
  const _RevealWidget({required this.child, this.delay = 0});
  @override
  State<_RevealWidget> createState() => _RevealWidgetState();
}

class _RevealWidgetState extends State<_RevealWidget> {
  bool _visible = false;
  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: VisibilityDetector(
        key: Key('reveal-stat-${widget.delay}-${widget.hashCode}'),
        onVisibilityChanged: (info) {
          if (info.visibleFraction > 0.05 && !_visible) setState(() => _visible = true);
        },
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: _visible ? 1.0 : 0.0),
          duration: Duration(milliseconds: 400 + widget.delay * 60),
          curve: Curves.fastOutSlowIn,
          builder: (_, val, child) => Transform.translate(
            offset: Offset(0, 40 * (1 - val)),
            child: Opacity(opacity: val.clamp(0, 1), child: child)),
          child: widget.child,
        ),
      ),
    );
  }
}
