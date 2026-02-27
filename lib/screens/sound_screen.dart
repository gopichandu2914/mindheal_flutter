import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_data.dart';
import '../providers/providers.dart';
import '../theme.dart';
import '../widgets/shared_widgets.dart';
import '../widgets/music_player_sheet.dart';
import '../widgets/story_reader_sheet.dart';

// ─────────────────────────────────────────────────────────────────────
// Sound Screen
// Three tabs: Ambient Sounds | Music Tracks | Sleep Stories
// ─────────────────────────────────────────────────────────────────────
class SoundScreen extends StatefulWidget {
  const SoundScreen({super.key});

  @override
  State<SoundScreen> createState() => _SoundScreenState();
}

class _SoundScreenState extends State<SoundScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      // ── Header ──────────────────────────────────────────────────
      const SectionHeader(
        label:    'Sound',
        subtitle: 'Sounds · Music · Sleep Stories',
      ),
      const SizedBox(height: 8),

      // ── Tab bar ─────────────────────────────────────────────────
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color:        AppColors.card,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TabBar(
          controller:    _tabCtrl,
          indicator:     BoxDecoration(
            color:        AppColors.blue,
            borderRadius: BorderRadius.circular(10),
          ),
          indicatorSize:        TabBarIndicatorSize.tab,
          labelColor:           Colors.white,
          unselectedLabelColor: AppColors.muted,
          labelStyle:           GoogleFonts.outfit(
            fontSize: 11, fontWeight: FontWeight.w600,
          ),
          dividerColor: Colors.transparent,
          tabs: const [
            Tab(text: '🎵  Sounds'),
            Tab(text: '🎶  Music'),
            Tab(text: '📖  Stories'),
          ],
        ),
      ),
      const SizedBox(height: 6),

      // ── Tab views ───────────────────────────────────────────────
      Expanded(
        child: TabBarView(
          controller: _tabCtrl,
          children: const [
            _AmbientSoundsTab(),
            _MusicTracksTab(),
            _SleepStoriesTab(),
          ],
        ),
      ),
    ]);
  }
}

// ─────────────────────────────────────────────────────────────────────
// Tab 1 – Ambient Sounds
// ─────────────────────────────────────────────────────────────────────
class _AmbientSoundsTab extends StatelessWidget {
  const _AmbientSoundsTab();

  @override
  Widget build(BuildContext context) {
    return Consumer<SoundProvider>(
      builder: (_, prov, __) {
        return Column(children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              itemCount: AppData.ambientSounds.length,
              itemBuilder: (_, i) {
                final s   = AppData.ambientSounds[i];
                final on  = prov.isActive(s.id);
                final vol = prov.volume(s.id);

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      colors: on
                          ? [
                              AppColors.blue.withOpacity(0.2),
                              AppColors.indigo.withOpacity(0.1),
                            ]
                          : [AppColors.card, AppColors.card],
                    ),
                    border: Border.all(
                      color: on
                          ? AppColors.blue.withOpacity(0.45)
                          : AppColors.border,
                    ),
                  ),
                  child: Column(children: [
                    // ── Sound row ─────────────────────────────────
                    ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: Text(s.emoji, style: const TextStyle(fontSize: 24)),
                      title: Text(
                        s.name,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                          color: on ? AppColors.text : AppColors.muted2,
                          letterSpacing: 0.4,
                        ),
                      ),
                      trailing: GestureDetector(
                        onTap: () => prov.toggle(s.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width:  40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: on ? AppColors.blue : AppColors.card2,
                            boxShadow: on
                                ? [
                                    BoxShadow(
                                      color:      AppColors.blue.withOpacity(0.4),
                                      blurRadius: 12,
                                    )
                                  ]
                                : [],
                          ),
                          child: Icon(
                            on
                                ? Icons.volume_up_rounded
                                : Icons.volume_off_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),

                    // ── Volume slider (visible when ON) ───────────
                    if (on)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Row(children: [
                          Text(
                            '${(vol * 100).round()}',
                            style: GoogleFonts.outfit(
                              fontSize: 10,
                              color: AppColors.muted,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                trackHeight: 4,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 8,
                                ),
                                activeTrackColor:   AppColors.blue,
                                inactiveTrackColor: AppColors.card2,
                                thumbColor:         AppColors.blue,
                                overlayShape:       SliderComponentShape.noOverlay,
                              ),
                              child: Slider(
                                value:     vol,
                                onChanged: (v) => prov.setVolume(s.id, v),
                              ),
                            ),
                          ),
                        ]),
                      ),
                  ]),
                );
              },
            ),
          ),

          // ── Stop all button ──────────────────────────────────
          if (prov.isActive('any'))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: GestureDetector(
                onTap: prov.stopAll,
                child: Container(
                  width:   double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [AppColors.rose, Color(0xFFBE185D)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:      AppColors.rose.withOpacity(0.35),
                        blurRadius: 18,
                        offset:     const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Text(
                    '⏹  Stop All Sounds',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ),
        ]);
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Tab 2 – Music Tracks
// ─────────────────────────────────────────────────────────────────────
class _MusicTracksTab extends StatelessWidget {
  const _MusicTracksTab();

  @override
  Widget build(BuildContext context) {
    final tracks = AppData.musicTracks;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 80),
      itemCount: tracks.length,
      itemBuilder: (_, i) {
        final t = tracks[i];

        return GestureDetector(
          onTap: () {
            final prov = context.read<PlayerProvider>();
            prov.loadTrack(t.id, t.durationSec);
            openMusicPlayer(context,
                name: t.name,
                desc: t.desc,
                icon: t.icon,
                color: t.color,
                duration: t.duration,
                durationSec: t.durationSec);
          },
          child: Container(
            margin:     const EdgeInsets.only(bottom: 10),
            padding:    const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color:        AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border:       Border.all(color: AppColors.border),
            ),
            child: Row(children: [
              // Icon box
              Container(
                width:  54,
                height: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    colors: [t.color.withOpacity(0.8), t.color.withOpacity(0.3)],
                  ),
                  boxShadow: [
                    BoxShadow(color: t.color.withOpacity(0.3), blurRadius: 10),
                  ],
                ),
                child: Center(child: Text(t.icon, style: const TextStyle(fontSize: 26))),
              ),
              const SizedBox(width: 12),

              // Info
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                  t.name,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  t.desc,
                  style: GoogleFonts.outfit(fontSize: 11, color: AppColors.muted),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(children: [
                  Container(
                    width:  26,
                    height: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: t.color.withOpacity(0.2),
                    ),
                    child: Icon(Icons.play_arrow_rounded, color: t.color, size: 16),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    t.duration,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: AppColors.muted2,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ]),
              ])),
            ]),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Tab 3 – Sleep Stories
// ─────────────────────────────────────────────────────────────────────
class _SleepStoriesTab extends StatelessWidget {
  const _SleepStoriesTab();

  @override
  Widget build(BuildContext context) {
    final stories = AppData.sleepStories;

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 80),
      itemCount: stories.length,
      itemBuilder: (_, i) {
        final s = stories[i];

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end:   Alignment.bottomRight,
              colors: [
                s.color.withOpacity(0.22),
                s.color.withOpacity(0.06),
                AppColors.card,
              ],
            ),
            border: Border.all(color: s.color.withOpacity(0.3)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              // ── Story card header ──────────────────────────────
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Emoji illustration
                Container(
                  width:  78,
                  height: 78,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end:   Alignment.bottomRight,
                      colors: [s.color.withOpacity(0.7), s.color.withOpacity(0.25)],
                    ),
                    boxShadow: [
                      BoxShadow(color: s.color.withOpacity(0.3), blurRadius: 14),
                    ],
                  ),
                  child: Center(
                    child: Text(s.emoji, style: const TextStyle(fontSize: 38)),
                  ),
                ),
                const SizedBox(width: 14),

                // Title + preview + meta
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    s.title,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 16,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    s.preview,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: AppColors.muted,
                      height: 1.5,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(children: [
                    // Narrator chip
                    _Chip(
                      icon:  Icons.headphones_rounded,
                      label: s.narrator,
                      color: s.color,
                    ),
                    const SizedBox(width: 6),
                    // Duration chip
                    _Chip(
                      icon:  Icons.access_time_rounded,
                      label: s.duration,
                      color: AppColors.muted2,
                      bg:    AppColors.card2,
                    ),
                  ]),
                ])),
              ]),
              const SizedBox(height: 14),

              // ── Action buttons ─────────────────────────────────
              Row(children: [
                // Listen  →  opens music player sheet
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final prov = context.read<PlayerProvider>();
                      prov.loadStory(s.id, s.durationSec, text: s.fullText);
                      openMusicPlayer(context,
                          name: s.title,
                          desc: s.narrator,
                          icon: s.emoji,
                          color: s.color,
                          duration: s.duration,
                          durationSec: s.durationSec);
                    },
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [s.color, s.color.withOpacity(0.75)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:      s.color.withOpacity(0.35),
                            blurRadius: 12,
                            offset:     const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const Icon(Icons.headphones_rounded, color: Colors.white, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Listen',
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Read  →  opens story reader sheet
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final prov = context.read<PlayerProvider>();
                      prov.loadStory(s.id, s.durationSec, text: s.fullText);
                      openStoryReader(
                          context,
                          title:       s.title,
                          narrator:    s.narrator,
                          emoji:       s.emoji,
                          color:       s.color,
                          duration:    s.duration,
                          durationSec: s.durationSec,
                          fullText:    s.fullText,
                      );
                    },
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color:  s.color.withOpacity(0.12),
                        border: Border.all(color: s.color.withOpacity(0.4)),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.menu_book_rounded, color: s.color, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Read',
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: s.color,
                          ),
                        ),
                      ]),
                    ),
                  ),
                ),
              ]),
            ]),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Small chip widget used inside story cards
// ─────────────────────────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  final IconData icon;
  final String   label;
  final Color    color;
  final Color?   bg;

  const _Chip({
    required this.icon,
    required this.label,
    required this.color,
    this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: bg ?? color.withOpacity(0.15),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 11, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: GoogleFonts.outfit(fontSize: 10, color: color),
        ),
      ]),
    );
  }
}
