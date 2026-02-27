import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../theme.dart';
import '../widgets/shared_widgets.dart';

// ─────────────────────────────────────────────────────────────────────
// Breath Screen
// ─────────────────────────────────────────────────────────────────────
class BreathScreen extends StatefulWidget {
  const BreathScreen({super.key});

  @override
  State<BreathScreen> createState() => _BreathScreenState();
}

class _BreathScreenState extends State<BreathScreen>
    with TickerProviderStateMixin {

  // ── Exercise state ─────────────────────────────────────────────────
  BreathExercise? _active;
  String _phase   = 'idle'; // idle | inhale | hold | exhale
  int    _counter = 0;
  int    _elapsed = 0;
  bool   _running = false;

  // ── Controllers ────────────────────────────────────────────────────
  late FlutterTts _tts;
  Timer? _phaseTimer;
  Timer? _elapsedTimer;
  late AnimationController _ballCtrl;
  late AnimationController _rippleCtrl;

  @override
  void initState() {
    super.initState();
    _tts = FlutterTts();
    _tts.setSpeechRate(0.42);
    _tts.setPitch(0.9);
    _ballCtrl   = AnimationController(vsync: this, duration: const Duration(seconds: 4));
    _rippleCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..repeat();
  }

  @override
  void dispose() {
    _phaseTimer?.cancel();
    _elapsedTimer?.cancel();
    _tts.stop();
    _ballCtrl.dispose();
    _rippleCtrl.dispose();
    super.dispose();
  }

  // ── TTS helpers ────────────────────────────────────────────────────
  void _speak(String text) {
    _tts.stop();
    _tts.speak(text);
  }

  // ── Exercise flow ──────────────────────────────────────────────────
  void _startExercise(BreathExercise ex) {
    setState(() {
      _active  = ex;
      _elapsed = 0;
      _running = true;
      _phase   = 'idle';
    });
    _speak("Let's begin. Get comfortable.");
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (_running && mounted) _runPhase(ex, 'inhale');
    });
    _elapsedTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_running || !mounted) return;
      setState(() => _elapsed++);
      if (_elapsed >= ex.minutes * 60) _stopExercise();
    });
  }

  void _runPhase(BreathExercise ex, String phase) {
    if (!_running || !mounted) return;

    final int dur  = _phaseDur(ex, phase);
    final String next = _nextPhase(ex, phase);

    // Skip phases with zero duration
    if (dur <= 0) { _runPhase(ex, next); return; }

    _speak(_phaseLabel(phase));

    if (phase == 'inhale') {
      _ballCtrl.duration = Duration(seconds: ex.inhale);
      _ballCtrl.forward(from: 0);
    } else if (phase == 'exhale') {
      _ballCtrl.duration = Duration(seconds: ex.exhale);
      _ballCtrl.reverse(from: 1);
    }

    if (mounted) setState(() { _phase = phase; _counter = dur; });

    int t = dur;
    _phaseTimer?.cancel();
    _phaseTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_running || !mounted) { timer.cancel(); return; }
      t--;
      setState(() => _counter = t);
      if (t <= 0) { timer.cancel(); _runPhase(ex, next); }
    });
  }

  int _phaseDur(BreathExercise ex, String phase) {
    if (phase == 'inhale') return ex.inhale;
    if (phase == 'hold')   return ex.hold;
    return ex.exhale;
  }

  String _nextPhase(BreathExercise ex, String phase) {
    if (phase == 'inhale') return ex.hold > 0 ? 'hold' : 'exhale';
    if (phase == 'hold')   return 'exhale';
    return 'inhale';
  }

  String _phaseLabel(String phase) {
    if (phase == 'inhale') return 'Breathe in';
    if (phase == 'hold')   return 'Hold';
    return 'Breathe out';
  }

  void _stopExercise() {
    _phaseTimer?.cancel();
    _elapsedTimer?.cancel();
    _tts.stop();
    _ballCtrl.stop();
    if (mounted) {
      setState(() {
        _active  = null;
        _phase   = 'idle';
        _running = false;
        _elapsed = 0;
        _counter = 0;
      });
    }
  }

  // ── Derived UI helpers ─────────────────────────────────────────────
  Color get _phaseColor {
    if (_phase == 'inhale') return AppColors.indigo;
    if (_phase == 'hold')   return AppColors.teal;
    return AppColors.blue;
  }

  String get _phaseDisplayLabel {
    if (_phase == 'inhale') return 'Breathe In';
    if (_phase == 'hold')   return 'Hold';
    if (_phase == 'exhale') return 'Breathe Out';
    return 'Get Ready';
  }

  // ── Build ──────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return _active != null ? _buildActive() : _buildList();
  }

  // ── Active exercise UI ─────────────────────────────────────────────
  Widget _buildActive() {
    final ex  = _active!;
    final pct = (_elapsed / (ex.minutes * 60)).clamp(0.0, 1.0);

    return Column(children: [
      SectionHeader(
        label:    'Breath',
        subtitle: '${ex.label} · ${ex.minutes} min',
      ),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [

        // Phase label
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            _phaseDisplayLabel,
            key: ValueKey(_phase),
            style: GoogleFonts.dmSerifDisplay(fontSize: 30, color: AppColors.text),
          ),
        ),
        const SizedBox(height: 36),

        // Breathing ball
        SizedBox(
          width:  280,
          height: 280,
          child: Stack(alignment: Alignment.center, children: [

            // Ripple rings
            ...List.generate(3, (i) {
              return AnimatedBuilder(
                animation: _rippleCtrl,
                builder: (_, __) {
                  final p = (_rippleCtrl.value + i * 0.33) % 1.0;
                  return Opacity(
                    opacity: ((1 - p) * 0.45).clamp(0.0, 0.5),
                    child: Container(
                      width:  180 + p * 110,
                      height: 180 + p * 110,
                      decoration: BoxDecoration(
                        shape:  BoxShape.circle,
                        border: Border.all(
                          color: _phaseColor.withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                    ),
                  );
                },
              );
            }),

            // Main ball
            AnimatedBuilder(
              animation: _ballCtrl,
              builder: (_, __) {
                final scale = _phase == 'hold'
                    ? 1.0
                    : 0.5 + _ballCtrl.value * 0.5;
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width:  190,
                    height: 190,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        center: const Alignment(-0.3, -0.3),
                        colors: [
                          _phaseColor.withOpacity(0.9),
                          _phaseColor.withOpacity(0.4),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:      _phaseColor.withOpacity(0.35),
                          blurRadius: 60,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(
                        '$_counter',
                        style: GoogleFonts.outfit(
                          fontSize: 58,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'SEC',
                        style: GoogleFonts.outfit(
                          fontSize: 9,
                          color: Colors.white54,
                          letterSpacing: 3,
                        ),
                      ),
                    ]),
                  ),
                );
              },
            ),
          ]),
        ),
        const SizedBox(height: 32),

        // Progress
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Column(children: [
            ThinProgressBar(value: pct, color: _phaseColor),
            const SizedBox(height: 8),
            Text(
              '${_elapsed ~/ 60}:${(_elapsed % 60).toString().padLeft(2, '0')} / ${ex.minutes}:00',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: AppColors.muted,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 32),

        // Stop button
        GestureDetector(
          onTap: _stopExercise,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: AppColors.card2,
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '■  Stop',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ])),
    ]);
  }

  // ── Exercise selection grid ────────────────────────────────────────
  Widget _buildList() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(
        label:    'Breath',
        subtitle: 'What do you want to reduce?',
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
        child: Text(
          'Tap an emotion for guided breathing with voice',
          style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
        ),
      ),
      const SizedBox(height: 12),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount:   2,
            childAspectRatio: 0.8,
            crossAxisSpacing: 12,
            mainAxisSpacing:  12,
          ),
          itemCount: AppData.breathExercises.length,
          itemBuilder: (_, i) {
            final ex = AppData.breathExercises[i];
            return GradientCard(
              color:   ex.color,
              onTap:   () => _startExercise(ex),
              padding: const EdgeInsets.all(16),
              radius:  18,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  ex.label,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                Text(
                  '${ex.minutes} min',
                  style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
                ),
                const Spacer(),
                Text(ex.emoji, style: const TextStyle(fontSize: 36)),
                const SizedBox(height: 8),
                Text(
                  ex.desc,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: ex.color,
                    height: 1.4,
                  ),
                ),
              ]),
            );
          },
        ),
      ),
    ]);
  }
}
