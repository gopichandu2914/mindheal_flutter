import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';

// ─────────────────────────────────────────────────────────────────────
// Stars Background
// ─────────────────────────────────────────────────────────────────────
class StarBackground extends StatefulWidget {
  final Widget child;
  const StarBackground({super.key, required this.child});

  @override
  State<StarBackground> createState() => _StarBackgroundState();
}

class _StarBackgroundState extends State<StarBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => CustomPaint(
          painter: _StarPainter(_ctrl.value),
          child: const SizedBox.expand(),
        ),
      ),
      widget.child,
    ]);
  }
}

class _StarPainter extends CustomPainter {
  final double t;
  _StarPainter(this.t);

  // Deterministic star positions generated once
  static final List<_Star> _stars = List.generate(42, (i) {
    double h(int v) {
      v = ((v >> 16) ^ v) * 0x45d9f3b;
      v = ((v >> 16) ^ v) * 0x45d9f3b;
      v = (v >> 16) ^ v;
      return (v.abs() % 10000) / 10000.0;
    }
    return _Star(
      x:    h(i ^ 0x1234),
      y:    h(i ^ 0x5678) * 0.38,
      r:    h(i ^ 0x9ABC) * 1.2 + 0.4,
      base: h(i ^ 0xDEF0) * 0.3 + 0.1,
    );
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint();
    for (final s in _stars) {
      final opacity = (s.base + 0.2 * t).clamp(0.0, 1.0);
      p.color = Colors.white.withOpacity(opacity);
      canvas.drawCircle(Offset(s.x * size.width, s.y * size.height), s.r, p);
    }
  }

  @override
  bool shouldRepaint(_StarPainter old) => old.t != t;
}

class _Star {
  final double x, y, r, base;
  const _Star({required this.x, required this.y, required this.r, required this.base});
}

// ─────────────────────────────────────────────────────────────────────
// Section Header  —  MINDHEAL label + big title + optional subtitle
// ─────────────────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String  label;
  final String? subtitle;

  const SectionHeader({super.key, required this.label, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          'MINDHEAL',
          style: GoogleFonts.outfit(
            fontSize: 10,
            color: AppColors.muted2,
            letterSpacing: 4,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.dmSerifDisplay(
            fontSize: 26,
            color: AppColors.text,
            letterSpacing: -0.5,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
          ),
        ],
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Gradient Card
// ─────────────────────────────────────────────────────────────────────
class GradientCard extends StatelessWidget {
  final Color       color;
  final Widget      child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final double      radius;

  const GradientCard({
    super.key,
    required this.color,
    required this.child,
    this.onTap,
    this.padding,
    this.radius = 18,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end:   Alignment.bottomRight,
            colors: [color.withOpacity(0.25), color.withOpacity(0.08)],
          ),
          border: Border.all(color: color.withOpacity(0.35), width: 1),
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Back Button
// ─────────────────────────────────────────────────────────────────────
class BackBtn extends StatelessWidget {
  final VoidCallback onTap;
  const BackBtn({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.card,
        ),
        child: const Icon(
          Icons.arrow_back_rounded,
          color: AppColors.text,
          size: 20,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Waveform Bars  —  animated equaliser bars
// ─────────────────────────────────────────────────────────────────────
class WaveformBars extends StatefulWidget {
  final Color  color;
  final int    count;
  final double maxHeight;

  const WaveformBars({
    super.key,
    required this.color,
    this.count     = 14,
    this.maxHeight = 24,
  });

  @override
  State<WaveformBars> createState() => _WaveformBarsState();
}

class _WaveformBarsState extends State<WaveformBars>
    with TickerProviderStateMixin {
  late List<AnimationController> _ctrls;
  late List<Animation<double>>   _anims;

  static const _heights = [
    0.4, 0.9, 0.6, 1.0, 0.7, 0.45, 0.85, 0.55,
    0.95, 0.65, 0.5, 0.8, 0.42, 0.75, 0.6,
  ];

  @override
  void initState() {
    super.initState();
    _ctrls = List.generate(widget.count, (i) {
      return AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 380 + i * 40),
      )..repeat(reverse: true);
    });
    _anims = List.generate(widget.count, (i) {
      return Tween<double>(begin: 0.15, end: _heights[i % _heights.length])
          .animate(CurvedAnimation(
            parent: _ctrls[i],
            curve: Curves.easeInOut,
          ));
    });
  }

  @override
  void dispose() {
    for (final c in _ctrls) c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:  MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(widget.count, (i) {
        return AnimatedBuilder(
          animation: _anims[i],
          builder: (_, __) => Container(
            width:  3,
            height: widget.maxHeight * _anims[i].value,
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            decoration: BoxDecoration(
              color:        widget.color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Thin progress bar
// ─────────────────────────────────────────────────────────────────────
class ThinProgressBar extends StatelessWidget {
  final double value;   // 0.0 – 1.0
  final Color  color;
  final double height;

  const ThinProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.height = 4,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        value:           value.clamp(0.0, 1.0),
        minHeight:       height,
        backgroundColor: AppColors.card2,
        valueColor:      AlwaysStoppedAnimation(color),
      ),
    );
  }
}
