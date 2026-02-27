import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../providers/providers.dart';
import '../theme.dart';
import '../widgets/shared_widgets.dart';
import '../widgets/music_player_sheet.dart';

// ─────────────────────────────────────────────────────────────────────
// Test Screen
// Three stages: intro → quiz → result
// ─────────────────────────────────────────────────────────────────────
class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(builder: (_, prov, __) {
      if (prov.stage == 'result') return const _ResultView();
      if (prov.stage == 'quiz')   return const _QuizView();
      return const _IntroView();
    });
  }
}

// ─────────────────────────────────────────────────────────────────────
// Intro
// ─────────────────────────────────────────────────────────────────────
class _IntroView extends StatelessWidget {
  const _IntroView();

  @override
  Widget build(BuildContext context) {
    final prov = context.read<TestProvider>();

    return Column(children: [
      const SectionHeader(
        label:    'Test',
        subtitle: 'PHQ Mental Health Assessment',
      ),
      Expanded(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          const SizedBox(height: 16),
          const Text('🧠', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          Text(
            'Mental Health Assessment',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'A quick check-in that measures your wellbeing across 7 areas and gives you personalised music and recovery tips.',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: AppColors.muted,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 24),

          // What's measured card
          Container(
            padding:    const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color:        AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "WHAT'S MEASURED",
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  color: AppColors.muted,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              ...[
                'Depression & mood',
                'Sleep quality',
                'Energy & appetite',
                'Self-confidence',
                'Focus & concentration',
                'Anxiety & worry',
                'Social functioning',
              ].asMap().entries.map((e) => Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: e.key < 6 ? AppColors.border : Colors.transparent,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(children: [
                  Container(
                    width: 5, height: 5,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.blue,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    e.value,
                    style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted2),
                  ),
                ]),
              )),
            ]),
          ),
          const SizedBox(height: 28),

          // Begin button
          GestureDetector(
            onTap: prov.startQuiz,
            child: Container(
              width:   double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                gradient: const LinearGradient(
                  colors: [AppColors.indigo, AppColors.blue],
                ),
                boxShadow: [
                  BoxShadow(
                    color:      AppColors.indigo.withOpacity(0.4),
                    blurRadius: 20,
                    offset:     const Offset(0, 8),
                  ),
                ],
              ),
              child: Text(
                'Begin Assessment →',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ]),
      )),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────────────
// Quiz
// ─────────────────────────────────────────────────────────────────────
class _QuizView extends StatefulWidget {
  const _QuizView();

  @override
  State<_QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<_QuizView> {
  int? _flash;

  void _choose(int optionIdx) {
    setState(() => _flash = optionIdx);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      final prov = context.read<TestProvider>();
      final q    = AppData.testQuestions[prov.currentIndex];
      prov.answer(q.id, optionIdx, AppData.testQuestions);
      if (mounted) setState(() => _flash = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(builder: (_, prov, __) {
      final q   = AppData.testQuestions[prov.currentIndex];
      final pct = prov.currentIndex / AppData.testQuestions.length;

      return Column(children: [
        const SectionHeader(label: 'Test'),

        // ── Progress area ──────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(
                'Question ${prov.currentIndex + 1} of ${AppData.testQuestions.length}',
                style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
              ),
              Text(
                '${(pct * 100).round()}% done',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: AppColors.blue2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ]),
            const SizedBox(height: 6),
            ThinProgressBar(value: pct, color: AppColors.indigo),
            const SizedBox(height: 10),

            // Dot indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: AppData.testQuestions.asMap().entries.map((e) {
                final isActive = e.key == prov.currentIndex;
                final isPast   = e.key <  prov.currentIndex;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width:  isActive ? 18 : 6,
                  height: 6,
                  margin: const EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: isPast
                        ? AppColors.blue
                        : isActive
                            ? AppColors.indigo
                            : AppColors.card2,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),

            // Category badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color:        AppColors.card2,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                q.category,
                style: GoogleFonts.outfit(
                  fontSize: 9,
                  color: AppColors.muted2,
                  letterSpacing: 2,
                ),
              ),
            ),
          ]),
        ),

        // ── Question + options ─────────────────────────────────
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Text(
                  q.text,
                  key: ValueKey(q.id),
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                    height: 1.65,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              ...q.options.asMap().entries.map((e) {
                final isFlash  = _flash == e.key;
                final isPrev   = prov.answers[q.id] == e.key;
                final isActive = isFlash || isPrev;

                return GestureDetector(
                  onTap: () => _choose(e.key),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin:  const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: isFlash
                          ? const LinearGradient(
                              colors: [AppColors.indigo, AppColors.blue])
                          : isPrev
                              ? LinearGradient(colors: [
                                  AppColors.indigo.withOpacity(0.5),
                                  AppColors.blue.withOpacity(0.4),
                                ])
                              : const LinearGradient(
                                  colors: [AppColors.card, AppColors.card]),
                      border: Border.all(
                        color: isActive ? AppColors.indigo : AppColors.border,
                      ),
                      boxShadow: isFlash
                          ? [
                              BoxShadow(
                                color:      AppColors.indigo.withOpacity(0.3),
                                blurRadius: 12,
                              )
                            ]
                          : [],
                    ),
                    child: Text(
                      e.value,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        fontWeight:
                            isActive ? FontWeight.w600 : FontWeight.w400,
                        color: isActive ? Colors.white : AppColors.muted2,
                      ),
                    ),
                  ),
                );
              }),
            ]),
          ),
        ),
      ]);
    });
  }
}

// ─────────────────────────────────────────────────────────────────────
// Result
// ─────────────────────────────────────────────────────────────────────
class _ResultView extends StatefulWidget {
  const _ResultView();

  @override
  State<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<_ResultView>
    with SingleTickerProviderStateMixin {
  late AnimationController _gaugeCtrl;
  late Animation<double>   _gaugeAnim;

  @override
  void initState() {
    super.initState();
    _gaugeCtrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 1300),
    );
    _gaugeAnim = CurvedAnimation(
      parent: _gaugeCtrl,
      curve:  Curves.easeOutCubic,
    );
    Future.delayed(
      const Duration(milliseconds: 400),
      () { if (mounted) _gaugeCtrl.forward(); },
    );
  }

  @override
  void dispose() {
    _gaugeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TestProvider>(builder: (_, prov, __) {
      final score      = prov.score;
      final color      = prov.levelColor;
      final level      = prov.level;
      final cats       = prov.categoryScores;
      final key        = prov.levelKey;
      final sugg       = AppData.suggestions[key]!;
      final trackNames = sugg['tracks']!;
      final tips       = sugg['tips']!;
      final recTracks  = AppData.musicTracks
          .where((t) => trackNames.contains(t.name))
          .toList();

      return Column(children: [
        const SectionHeader(label: 'Test', subtitle: 'Your Results'),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
          child: Column(children: [

            // ── Gauge ────────────────────────────────────────────
            SizedBox(
              height: 180,
              child: AnimatedBuilder(
                animation: _gaugeAnim,
                builder: (_, __) => CustomPaint(
                  painter: _GaugePainter(
                    progress: _gaugeAnim.value,
                    score:    score,
                    color:    color,
                  ),
                  child: const SizedBox(width: 240, height: 180),
                ),
              ),
            ),

            Text(
              level,
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              level == 'Minimal'
                  ? "You're doing really well 🌟"
                  : level == 'Mild'
                      ? 'Some areas to work on'
                      : level == 'Moderate'
                          ? 'Consider talking to someone you trust'
                          : 'Please reach out for professional support 💙',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
            ),
            const SizedBox(height: 20),

            // ── Category Breakdown ────────────────────────────────
            _Card(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  '📊  Score by Category',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.muted2,
                  ),
                ),
                const SizedBox(height: 12),
                ...cats.entries.map((e) {
                  final pct      = e.value;
                  final barColor = pct < 0.35
                      ? AppColors.green
                      : pct < 0.65
                          ? AppColors.amber
                          : AppColors.rose;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Text(
                          e.key,
                          style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted2),
                        ),
                        Text(
                          '${(pct * 100).round()}%',
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: barColor,
                          ),
                        ),
                      ]),
                      const SizedBox(height: 4),
                      AnimatedBuilder(
                        animation: _gaugeAnim,
                        builder: (_, __) => ThinProgressBar(
                          value:  pct * _gaugeAnim.value,
                          color:  barColor,
                          height: 4,
                        ),
                      ),
                    ]),
                  );
                }),
              ]),
            ),
            const SizedBox(height: 14),

            // ── Recommended Music ─────────────────────────────────
            _Card(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  '🎵  Recommended Music',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue2,
                  ),
                ),
                const SizedBox(height: 12),
                ...recTracks.asMap().entries.map((e) {
                  final t = e.value;
                  return GestureDetector(
                    onTap: () {
                      final prov = context.read<PlayerProvider>();
                      prov.loadTrack(t.id, t.durationSec);
                      openMusicPlayer(
                        context,
                        name:        t.name,
                        desc:        t.desc,
                        icon:        t.icon,
                        color:       t.color,
                        duration:    t.duration,
                        durationSec: t.durationSec,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: e.key < recTracks.length - 1
                                ? AppColors.border
                                : Colors.transparent,
                          ),
                        ),
                      ),
                      child: Row(children: [
                        Container(
                          width:  42,
                          height: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [t.color.withOpacity(0.8), t.color.withOpacity(0.3)],
                            ),
                          ),
                          child: Center(child: Text(t.icon, style: const TextStyle(fontSize: 20))),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t.name, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
                          Text(t.desc, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted)),
                        ])),
                        Text(
                          t.duration,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: AppColors.muted2,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width:  28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: t.color.withOpacity(0.2),
                          ),
                          child: Icon(Icons.play_arrow_rounded, color: t.color, size: 16),
                        ),
                      ]),
                    ),
                  );
                }),
              ]),
            ),
            const SizedBox(height: 14),

            // ── Tips ──────────────────────────────────────────────
            _Card(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  '💡  Personalized Tips',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.teal,
                  ),
                ),
                const SizedBox(height: 12),
                ...tips.asMap().entries.map((e) => Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: e.key < tips.length - 1
                            ? AppColors.border
                            : Colors.transparent,
                      ),
                    ),
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width:  20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withOpacity(0.2),
                      ),
                      child: Center(
                        child: Text(
                          '${e.key + 1}',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        e.value,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: AppColors.muted2,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 14),

            // ── Retake banner ─────────────────────────────────────
            Container(
              width:   double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.2), color.withOpacity(0.06)],
                ),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Column(children: [
                Text(
                  'Recommended retake in',
                  style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
                ),
                const SizedBox(height: 4),
                Text(
                  '7 days',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 14),

            // ── Retake button ─────────────────────────────────────
            GestureDetector(
              onTap: () {
                _gaugeCtrl.reset();
                context.read<TestProvider>().reset();
              },
              child: Container(
                width:   double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color:        AppColors.card2,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '↺  Retake Assessment',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text,
                  ),
                ),
              ),
            ),
          ]),
        )),
      ]);
    });
  }
}

// ─────────────────────────────────────────────────────────────────────
// Simple card wrapper
// ─────────────────────────────────────────────────────────────────────
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:    const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Semicircle gauge painter
// ─────────────────────────────────────────────────────────────────────
class _GaugePainter extends CustomPainter {
  final double progress; // 0.0 → 1.0  (animated)
  final int    score;    // 0 → 100
  final Color  color;

  const _GaugePainter({
    required this.progress,
    required this.score,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width  / 2;
    final cy = size.height * 0.78;
    final r  = size.width  * 0.38;

    // Track arc
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      math.pi, math.pi, false,
      Paint()
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap   = StrokeCap.round
        ..color       = const Color(0xFF1E293B),
    );

    // Filled arc  (gradient green → amber → red)
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      math.pi,
      math.pi * (score / 100) * progress,
      false,
      Paint()
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap   = StrokeCap.round
        ..shader      = SweepGradient(
            startAngle: 0,
            endAngle:   math.pi * 2,
            colors: const [
              Color(0xFF10B981),
              Color(0xFFF59E0B),
              Color(0xFFF43F5E),
            ],
            stops: const [0.0, 0.5, 1.0],
          ).createShader(
            Rect.fromCircle(center: Offset(cx, cy), radius: r),
          ),
    );

    // Needle
    final angle = math.pi + (score / 100) * math.pi * progress;
    canvas.drawLine(
      Offset(cx, cy + 4),
      Offset(cx + (r - 8) * math.cos(angle), cy + (r - 8) * math.sin(angle)),
      Paint()
        ..color       = color
        ..strokeWidth = 3
        ..strokeCap   = StrokeCap.round,
    );
    // Centre dot
    canvas.drawCircle(Offset(cx, cy), 8, Paint()..color = color);
    canvas.drawCircle(Offset(cx, cy), 5, Paint()..color = const Color(0xFF080C14));

    // Score text
    final tp = TextPainter(
      text: TextSpan(
        text:  '$score',
        style: TextStyle(
          color:      Colors.white,
          fontSize:   32,
          fontWeight: FontWeight.w800,
          fontFamily: 'Outfit',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(cx - tp.width / 2, cy + 12));
  }

  @override
  bool shouldRepaint(_GaugePainter old) => old.progress != progress;
}
