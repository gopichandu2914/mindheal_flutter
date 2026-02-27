import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mindheal/providers/providers.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import 'shared_widgets.dart';

// ─────────────────────────────────────────────────────────────────────
// Story Reader Sheet
// Shows the full story text with an embedded audio player strip.
// ─────────────────────────────────────────────────────────────────────
class StoryReaderSheet extends StatefulWidget {
  final String title;
  final String narrator;
  final String emoji;
  final Color  color;
  final String duration;
  final int    durationSec;
  final String fullText;

  const StoryReaderSheet({
    super.key,
    required this.title,
    required this.narrator,
    required this.emoji,
    required this.color,
    required this.duration,
    required this.durationSec,
    required this.fullText,
  });

  @override
  State<StoryReaderSheet> createState() => _StoryReaderSheetState();
}

class _StoryReaderSheetState extends State<StoryReaderSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  void _togglePlay() {
    final prov = context.read<PlayerProvider>();
    prov.togglePlay();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  String _fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Consumer<PlayerProvider>(builder: (ctx, prov, _) {
      final playing = prov.playing;
      final elapsed = prov.elapsed;
      final pct = prov.totalSec > 0 ? elapsed / prov.totalSec : 0.0;

      return DraggableScrollableSheet(
        initialChildSize: 0.92,
        minChildSize:     0.5,
        maxChildSize:     0.95,
        builder: (_, scrollCtrl) => Container(
        decoration: const BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(children: [
          // ── Header + player strip ─────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Column(children: [
              // Handle
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.card2,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Title row
              Row(children: [
                Container(
                  width: 56, height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(colors: [
                      widget.color.withOpacity(0.8),
                      widget.color.withOpacity(0.3),
                    ]),
                  ),
                  child: Center(
                    child: Text(widget.emoji, style: const TextStyle(fontSize: 28)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.text,
                    ),
                  ),
                  Text(
                    widget.narrator,
                    style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
                  ),
                  Text(
                    widget.duration,
                    style: GoogleFonts.outfit(fontSize: 11, color: widget.color),
                  ),
                ])),
                GestureDetector(
                  onTap: _togglePlay,
                  child: AnimatedBuilder(
                    animation: _pulseCtrl,
                    builder: (_, child) => Container(
                      width: 52, height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [widget.color, widget.color.withOpacity(0.7)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: widget.color.withOpacity(
                              playing ? 0.2 + 0.2 * _pulseCtrl.value : 0.3,
                            ),
                            blurRadius: playing ? 16 + 8 * _pulseCtrl.value : 14,
                          ),
                        ],
                      ),
                      child: child,
                    ),
                    child: Icon(
                      playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 14),
              // Progress bar
              ThinProgressBar(value: pct, color: widget.color),
              const SizedBox(height: 6),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(
                  _fmt(elapsed),
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: AppColors.muted,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  widget.duration,
                  style: GoogleFonts.outfit(fontSize: 10, color: AppColors.muted),
                ),
              ]),
              const SizedBox(height: 8),
              Divider(color: AppColors.border.withOpacity(0.5), height: 1),
            ]),
          ),
          // ── Story Text ────────────────────────────────────────
          Expanded(
            child: ListView(
              controller: scrollCtrl,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              children: widget.fullText
                  .split('\n\n')
                  .map((para) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          para.trim(),
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            color: AppColors.muted2,
                            height: 1.85,
                            fontStyle: para.trim().startsWith('Close') ||
                                    para.trim().startsWith('Let') ||
                                    para.trim().startsWith('Settle') ||
                                    para.trim().startsWith('Take')
                                ? FontStyle.italic
                                : FontStyle.normal,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
        ]),
      ),
    );
        },
      );
    }
  }
// Helper to open the sheet
void openStoryReader(
  BuildContext context, {
  required String title,
  required String narrator,
  required String emoji,
  required Color  color,
  required String duration,
  required int    durationSec,
  required String fullText,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => StoryReaderSheet(
      title:       title,
      narrator:    narrator,
      emoji:       emoji,
      color:       color,
      duration:    duration,
      durationSec: durationSec,
      fullText:    fullText,
    ),
  );
}
  