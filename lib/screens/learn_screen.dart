import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../theme.dart';
import '../widgets/shared_widgets.dart';

// ─────────────────────────────────────────────────────────────────────
// Learn Screen
// Three views: course list → chapter list → chapter content
// ─────────────────────────────────────────────────────────────────────
class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  LearnCourse?  _course;
  LearnChapter? _chapter;

  @override
  Widget build(BuildContext context) {
    if (_chapter != null && _course != null) return _buildChapterContent();
    if (_course != null)                     return _buildChapterList();
    return _buildCourseList();
  }

  // ── Course list ────────────────────────────────────────────────────
  Widget _buildCourseList() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(
        label:    'Learn',
        subtitle: 'Interactive courses with theory & practice',
      ),
      Expanded(
        child: Consumer<LearnProvider>(
          builder: (_, prov, __) => ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
            itemCount: AppData.learnCourses.length,
            itemBuilder: (_, i) {
              final c       = AppData.learnCourses[i];
              final chIds   = c.chapters.map((ch) => ch.id).toList();
              final done    = prov.doneCount(c.id, chIds);
              final pct     = done / c.chapters.length;

              return GestureDetector(
                onTap: () => setState(() => _course = c),
                child: GradientCard(
                  color:   c.color,
                  padding: const EdgeInsets.all(20),
                  radius:  20,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(c.icon, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 10),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(
                          c.title,
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          c.desc,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: AppColors.muted,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${c.chapters.length} chapters · $done/${c.chapters.length} done',
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            color: c.color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ])),
                    ]),
                    const SizedBox(height: 14),
                    ThinProgressBar(value: pct, color: c.color, height: 3),
                  ]),
                ),
              );
            },
          ),
        ),
      ),
    ]);
  }

  // ── Chapter list ───────────────────────────────────────────────────
  Widget _buildChapterList() {
    final c = _course!;
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
        child: Row(children: [
          BackBtn(onTap: () => setState(() { _course = null; })),
          const SizedBox(width: 12),
          Text(
            c.title,
            style: GoogleFonts.outfit(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
            ),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      Expanded(
        child: Consumer<LearnProvider>(
          builder: (_, prov, __) => ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
            itemCount: c.chapters.length,
            itemBuilder: (_, i) {
              final ch     = c.chapters[i];
              final isDone = prov.isDone(c.id, ch.id);

              return GestureDetector(
                onTap: () => setState(() => _chapter = ch),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: isDone
                        ? LinearGradient(
                            colors: [
                              c.color.withOpacity(0.2),
                              c.color.withOpacity(0.06),
                            ],
                          )
                        : const LinearGradient(colors: [AppColors.card, AppColors.card]),
                    border: Border.all(
                      color: isDone ? c.color.withOpacity(0.4) : AppColors.border,
                    ),
                  ),
                  child: Row(children: [
                    // Number / checkmark bubble
                    Container(
                      width:  28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone ? c.color : AppColors.card2,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
                            : Text(
                                '${i + 1}',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.muted,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Title + duration
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(
                        ch.title,
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDone ? c.color : AppColors.text,
                        ),
                      ),
                      Text(
                        '${ch.duration} read',
                        style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
                      ),
                    ])),
                    Icon(Icons.chevron_right_rounded, color: AppColors.muted),
                  ]),
                ),
              );
            },
          ),
        ),
      ),
    ]);
  }

  // ── Chapter content ────────────────────────────────────────────────
  Widget _buildChapterContent() {
    final c  = _course!;
    final ch = _chapter!;

    return Column(children: [
      // Back + breadcrumb
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
        child: Row(children: [
          BackBtn(onTap: () => setState(() => _chapter = null)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              c.title,
              style: GoogleFonts.outfit(
                fontSize: 10,
                color: AppColors.muted,
                letterSpacing: 2,
              ),
            ),
            Text(
              ch.title,
              style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
          ])),
        ]),
      ),

      // Content
      Expanded(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            ...ch.content.split('\n\n').map((para) => Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Text(
                para.trim(),
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: AppColors.muted2,
                  height: 1.85,
                ),
              ),
            )),
            const SizedBox(height: 8),

            // Mark complete
            Consumer<LearnProvider>(
              builder: (_, prov, __) {
                final isDone = prov.isDone(c.id, ch.id);
                return GestureDetector(
                  onTap: isDone
                      ? null
                      : () {
                          prov.markDone(c.id, ch.id);
                          setState(() => _chapter = null);
                        },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width:   double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: LinearGradient(
                        colors: isDone
                            ? [AppColors.card2, AppColors.card2]
                            : [c.color, c.color.withOpacity(0.7)],
                      ),
                    ),
                    child: Text(
                      isDone ? '✓  Completed' : '✓  Mark as Complete',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isDone ? AppColors.muted : Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    ]);
  }
}
