import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'theme.dart';
import 'providers/providers.dart';
import 'screens/breath_screen.dart';
import 'screens/sound_screen.dart';
import 'screens/learn_screen.dart';
import 'screens/test_screen.dart';
import 'widgets/shared_widgets.dart';

// ─────────────────────────────────────────────────────────────────────
// Entry point
// ─────────────────────────────────────────────────────────────────────
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor:           Colors.transparent,
    statusBarIconBrightness:  Brightness.light,
    systemNavigationBarColor: AppColors.bg,
  ));

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SoundProvider()),
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
        ChangeNotifierProvider(create: (_) => LearnProvider()),
        ChangeNotifierProvider(create: (_) => TestProvider()),
      ],
      child: const MindHealApp(),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────
// Root widget
// ─────────────────────────────────────────────────────────────────────
class MindHealApp extends StatelessWidget {
  const MindHealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:                  'MindHeal',
      debugShowCheckedModeBanner: false,
      theme:                  AppTheme.dark,
      home:                   const HomeShell(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Home Shell  —  handles tab routing + star background + bottom nav
// ─────────────────────────────────────────────────────────────────────
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;

  static const _screens = [
    BreathScreen(),
    SoundScreen(),
    LearnScreen(),
    TestScreen(),
  ];

  static const _navItems = [
    _NavItem(label: 'Breath',  icon: Icons.air_rounded,          activeIcon: Icons.air_rounded),
    _NavItem(label: 'Sound',   icon: Icons.music_note_outlined,  activeIcon: Icons.music_note_rounded),
    _NavItem(label: 'Learn',   icon: Icons.menu_book_outlined,   activeIcon: Icons.menu_book_rounded),
    _NavItem(label: 'Test',    icon: Icons.psychology_outlined,  activeIcon: Icons.psychology_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(children: [

        // ── Star background (top portion only) ──────────────────
        const Positioned(
          top: 0, left: 0, right: 0, height: 220,
          child: StarBackground(child: SizedBox.expand()),
        ),

        // ── Screen content (safe area) ───────────────────────────
        SafeArea(
          child: Column(children: [
            Expanded(
              child: IndexedStack(
                index: _tab,
                children: _screens,
              ),
            ),
            const SizedBox(height: 62), // space for nav bar
          ]),
        ),

        // ── Bottom navigation bar ────────────────────────────────
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: _BottomNavBar(
            items:   _navItems,
            current: _tab,
            onTap:   (i) => setState(() => _tab = i),
          ),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────
// Bottom Navigation Bar
// ─────────────────────────────────────────────────────────────────────
class _NavItem {
  final String   label;
  final IconData icon;
  final IconData activeIcon;
  const _NavItem({required this.label, required this.icon, required this.activeIcon});
}

class _BottomNavBar extends StatelessWidget {
  final List<_NavItem>   items;
  final int              current;
  final ValueChanged<int> onTap;

  const _BottomNavBar({
    required this.items,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:  const Color(0xF5080C14),
        border: Border(
          top: BorderSide(color: AppColors.border.withOpacity(0.8), width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color:      Colors.black.withOpacity(0.5),
            blurRadius: 20,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: items.asMap().entries.map((e) {
              final isActive = e.key == current;
              final item     = e.value;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onTap(e.key);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        isActive ? item.activeIcon : item.icon,
                        key:   ValueKey(isActive),
                        color: isActive ? AppColors.blue : AppColors.muted,
                        size:  22,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.label,
                      style: GoogleFonts.outfit(
                        fontSize:   9,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        color: isActive ? AppColors.blue : AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width:  isActive ? 22 : 0,
                      height: 2,
                      decoration: BoxDecoration(
                        color:        AppColors.blue,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ]),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
