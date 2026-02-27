import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindheal/providers/providers.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import 'shared_widgets.dart';

// ─────────────────────────────────────────────────────────────────────
// Standalone Music Player Bottom Sheet
// Does not depend on any Provider — all state is local.
// ─────────────────────────────────────────────────────────────────────
class MusicPlayerSheet extends StatefulWidget {
  final String name;
  final String desc;
  final String icon;
  final Color  color;
  final String duration;
  final int    durationSec;

  const MusicPlayerSheet({
    super.key,
    required this.name,
    required this.desc,
    required this.icon,
    required this.color,
    required this.duration,
    required this.durationSec,
  });

  @override
  State<MusicPlayerSheet> createState() => _MusicPlayerSheetState();
}

class _MusicPlayerSheetState extends State<MusicPlayerSheet>
    with SingleTickerProviderStateMixin {
  bool   _playing = true;
  int    _elapsed = 0;
  Timer? _timer;

  late AnimationController _waveCtrl;

  @override
  void initState() {
    super.initState();
    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_playing) {
        if (_elapsed < widget.durationSec) {
          setState(() => _elapsed++);
        } else {
          setState(() { _playing = false; _elapsed = 0; });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _waveCtrl.dispose();
    super.dispose();
  }

  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final double pct =
        widget.durationSec > 0 ? _elapsed / widget.durationSec : 0.0;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [

        // ── Handle ────────────────────────────────────────────────
        Center(
          child: Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: AppColors.card2,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 22),

        // ── Album Art ─────────────────────────────────────────────
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end:   Alignment.bottomRight,
              colors: [
                widget.color.withOpacity(0.7),
                widget.color.withOpacity(0.15),
                const Color(0xFF05080F),
              ],
            ),
          ),
          child: Stack(alignment: Alignment.center, children: [
            Text(widget.icon, style: const TextStyle(fontSize: 70)),
            if (_playing)
              Positioned(
                bottom: 14,
                child: WaveformBars(color: widget.color, count: 14, maxHeight: 22),
              ),
          ]),
        ),
        const SizedBox(height: 20),

        // ── Track Info ────────────────────────────────────────────
        Text(
          widget.name,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          widget.desc,
          style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
        ),
        const SizedBox(height: 20),

        // ── Seek Bar ──────────────────────────────────────────────
        LayoutBuilder(builder: (ctx, constraints) {
          return GestureDetector(
            onHorizontalDragUpdate: (d) {
              final newPct = (d.localPosition.dx / constraints.maxWidth)
                  .clamp(0.0, 1.0);
              setState(() {
                _elapsed = (newPct * widget.durationSec).round();
              });
            },
            child: Container(
              height: 20,
              color: Colors.transparent,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Stack(children: [
                  Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.card2,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: pct.clamp(0.0, 1.0),
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [widget.color, widget.color.withOpacity(0.6)],
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ]),
              ]),
            ),
          );
        }),
        const SizedBox(height: 6),

        // ── Time labels ────────────────────────────────────────────
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(
            _fmt(_elapsed),
            style: GoogleFonts.outfit(
              fontSize: 11,
              color: AppColors.muted,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            widget.duration,
            style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
          ),
        ]),
        const SizedBox(height: 22),

        // ── Controls ──────────────────────────────────────────────
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _CtrlBtn(
            icon: Icons.skip_previous_rounded,
            onTap: () => setState(() => _elapsed = 0),
          ),
          const SizedBox(width: 20),
          GestureDetector(
            onTap: () => setState(() => _playing = !_playing),
            child: Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [widget.color, widget.color.withOpacity(0.7)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                _playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
          const SizedBox(width: 20),
          _CtrlBtn(
            icon: Icons.skip_next_rounded,
            onTap: () => setState(() { _elapsed = 0; _playing = true; }),
          ),
        ]),
        const SizedBox(height: 18),

        // ── Close ─────────────────────────────────────────────────
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(
              color: AppColors.card2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              'Close',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.muted2,
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class _CtrlBtn extends StatelessWidget {
  final IconData     icon;
  final VoidCallback onTap;
  const _CtrlBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.card2,
        ),
        child: Icon(icon, color: AppColors.muted2, size: 22),
      ),
    );
  }
}

// Helper to open the sheet
void openMusicPlayer(
  BuildContext context, {
  required String name,
  required String desc,
  required String icon,
  required Color  color,
  required String duration,
  required int    durationSec,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => MusicPlayerSheet(
      name:        name,
      desc:        desc,
      icon:        icon,
      color:       color,
      duration:    duration,
      durationSec: durationSec,
    ),
  );
}
