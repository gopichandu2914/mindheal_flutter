# MindHeal — Flutter Mental Health App

## Project Structure

```
lib/
├── main.dart                        ← App entry, HomeShell, BottomNavBar
├── theme.dart                       ← AppColors, AppTheme
├── models/
│   └── models.dart                  ← All data classes
├── data/
│   └── app_data.dart                ← All static content (exercises, tracks, stories, etc.)
├── providers/
│   └── providers.dart               ← SoundProvider, PlayerProvider, LearnProvider, TestProvider
├── screens/
│   ├── breath_screen.dart           ← Guided breathing with TTS voice
│   ├── sound_screen.dart            ← Ambient sounds + Music + Sleep Stories
│   ├── learn_screen.dart            ← Courses and chapters
│   └── test_screen.dart             ← PHQ quiz + animated gauge + results
└── widgets/
    ├── shared_widgets.dart          ← StarBackground, SectionHeader, GradientCard, WaveformBars, etc.
    ├── music_player_sheet.dart      ← Full music player bottom sheet
    └── story_reader_sheet.dart      ← Sleep story reader with embedded player
```

## Features

### 🌬️ Breath Tab
- 6 emotion-based breathing exercises (Anxiety, Anger, Irritation, Sadness, Fear, Worry)
- Animated breathing ball with ripple rings — scales in/out with the phase
- Text-to-speech voice says "Breathe in / Hold / Breathe out"
- Progress bar + timer display
- Stop button cancels immediately

### 🔊 Sound Tab — 3 sub-tabs
- **🎵 Sounds** — 8 ambient sounds (Rain, Ocean, Fire, Forest, Thunder, Wind, Café, White Noise)
  - Toggle on/off individually
  - Volume slider per sound
  - Stop All button
- **🎶 Music** — 8 curated healing tracks with full music player
  - Seek bar, play/pause, skip controls
  - Animated waveform bars while playing
- **📖 Stories** — 6 original sleep stories
  - Adventures of Tim Boy, The Moonlit Garden, The Old Lighthouse Keeper, Pollyanna's Meadow, The Cloud Shepherd, River of Stars
  - **Listen** button opens music player sheet
  - **Read** button opens scrollable story text with embedded player strip

### 📚 Learn Tab
- 3 courses: Core Concepts, Overcoming Depression, Personal Harmony
- 4 chapters each with full text content
- Chapter progress tracked across sessions (per session)
- Visual progress bar per course
- Mark as Complete button

### 🧠 Test Tab
- 10-question PHQ-style assessment
- Animated dot progress indicators
- Animated semicircle gauge with needle on results
- Category breakdown bars (Depression, Sleep, Energy, Appetite, Confidence, Focus, Anxiety, Social)
- Personalised music recommendations + recovery tips
- Retake in 7 days banner

## Setup

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- Android Studio or VS Code with Flutter & Dart plugins

### Run

```bash
# 1. Get dependencies
flutter pub get

# 2. Run on connected device / emulator
flutter run

# 3. Build release APK
flutter build apk --release
```

### Dependencies

| Package        | Purpose                              |
|----------------|--------------------------------------|
| `provider`     | State management                     |
| `google_fonts` | Outfit + DM Serif Display fonts      |
| `flutter_tts`  | Text-to-speech for breathing guide   |

## Notes
- No internet required — all data is embedded
- TTS works on Android out of the box; iOS may need TTS engine installed
- Sounds/music are simulated (no actual audio files required to run the UI)
