import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ─────────────────────────────────────────────────────────────────────
// Sound Provider  —  ambient sounds on/off + volume
// ─────────────────────────────────────────────────────────────────────
class SoundProvider extends ChangeNotifier {
  final _players = <String, AudioPlayer>{};
  final Map<String, bool> _active = {};
  final Map<String, double> _volumes = {};

  bool isActive(String id) => _active[id] ?? false;
  double volume(String id) => _volumes[id] ?? 0.5;

  void toggle(String id) {
    final on = !(_active[id] ?? false);
    _active[id] = on;
    _volumes.putIfAbsent(id, () => 0.5);

    if (on) {
      final player = AudioPlayer()..setReleaseMode(ReleaseMode.loop);
      player.setVolume(_volumes[id]!);
      player.play(AssetSource('sounds/$id.mp3'));
      _players[id] = player;
    } else {
      _players[id]?.stop();
      _players[id]?.dispose();
      _players.remove(id);
    }

    notifyListeners();
  }

  void setVolume(String id, double v) {
    _volumes[id] = v;
    _players[id]?.setVolume(v);
    notifyListeners();
  }

  void stopAll() {
    for (final p in _players.values) {
      p.stop();
      p.dispose();
    }
    _players.clear();
    _active.clear();
    notifyListeners();
  }
}

// ─────────────────────────────────────────────────────────────────────
// Player Provider  —  music track + story player state
// ─────────────────────────────────────────────────────────────────────
class PlayerProvider extends ChangeNotifier {
  // Common player state
  bool    _playing    = false;
  int     _elapsed    = 0;
  int     _totalSec   = 1;

  Timer? _tickTimer;

  // What is loaded
  String? _trackId;
  String? _storyId;

  // audio player / tts
  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  // Getters
  bool    get playing   => _playing;
  int     get elapsed   => _elapsed;
  int     get totalSec  => _totalSec;
  String? get trackId   => _trackId;
  String? get storyId   => _storyId;
  bool    get hasTrack  => _trackId != null;
  bool    get hasStory  => _storyId != null;
  bool    get hasAnything => hasTrack || hasStory;
  double  get progress  => _totalSec > 0 ? (_elapsed / _totalSec).clamp(0.0, 1.0) : 0.0;

  String fmt(int s) =>
      '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  PlayerProvider() {
    // listen for completion of asset playback
    _player.onPlayerComplete.listen((_) {
      _playing = false;
      _elapsed = 0;
      _tickTimer?.cancel();
      notifyListeners();
    });
  }

  // internal tick automatically scheduled
  void _startTimer() {
    _tickTimer?.cancel();
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_playing) return;
      if (_elapsed < _totalSec) {
        _elapsed++;
        notifyListeners();
      } else {
        _playing = false;
        _elapsed = 0;
        _tickTimer?.cancel();
        notifyListeners();
      }
    });
  }

  void _stopTimer() {
    _tickTimer?.cancel();
    _tickTimer = null;
  }

  // Load a music track (assumes assets/music/<id>.mp3)
  void loadTrack(String id, int durationSec) async {
    _trackId  = id;
    _storyId  = null;
    _elapsed  = 0;
    _totalSec = durationSec;
    _playing  = true;
    await _player.stop();
    await _player.setReleaseMode(ReleaseMode.stop);
    await _player.play(AssetSource('music/$id.mp3'));
    _startTimer();
    notifyListeners();
  }

  // Load a sleep story either by playing an audio file or TTS
  void loadStory(String id, int durationSec, {String? text}) async {
    _storyId  = id;
    _trackId  = null;
    _elapsed  = 0;
    _totalSec = durationSec;
    _playing  = true;
    await _player.stop();

    if (text != null) {
      // start speaking via TTS; we do not rely on _player for duration
      await _tts.stop();
      _tts.setSpeechRate(0.42);
      _tts.setPitch(0.9);
      _tts.speak(text);
    } else {
      await _player.play(AssetSource('stories/$id.mp3'));
    }

    _startTimer();
    notifyListeners();
  }

  void togglePlay() async {
    if (_playing) {
      _playing = false;
      await _player.pause();
      await _tts.stop();
      _stopTimer();
    } else {
      _playing = true;
      if (hasTrack || (hasStory && _player.state != PlayerState.playing)) {
        await _player.resume();
      }
      _startTimer();
      // tts will resume automatically as _playing is true
    }
    notifyListeners();
  }

  void seek(double fraction) {
    _elapsed = (fraction.clamp(0.0, 1.0) * _totalSec).round();
    if (hasTrack) {
      _player.seek(Duration(seconds: _elapsed));
    }
    notifyListeners();
  }

  void restart() {
    _elapsed = 0;
    _playing = true;
    if (hasTrack) {
      _player.seek(Duration.zero);
      _player.resume();
    }
    notifyListeners();
  }

  void close() async {
    await _player.stop();
    await _tts.stop();
    _trackId = null;
    _storyId = null;
    _playing = false;
    _elapsed = 0;
    _stopTimer();
    notifyListeners();
  }
}

// ─────────────────────────────────────────────────────────────────────
// Learn Provider  —  tracks completed chapters
// ─────────────────────────────────────────────────────────────────────
class LearnProvider extends ChangeNotifier {
  final Set<String> _done = {};

  bool isDone(String courseId, String chapterId) =>
      _done.contains('${courseId}_$chapterId');

  int doneCount(String courseId, List<String> chapterIds) =>
      chapterIds.where((id) => _done.contains('${courseId}_$id')).length;

  void markDone(String courseId, String chapterId) {
    _done.add('${courseId}_$chapterId');
    notifyListeners();
  }
}

// ─────────────────────────────────────────────────────────────────────
// Test Provider  —  quiz answers and computed result
// ─────────────────────────────────────────────────────────────────────
class TestProvider extends ChangeNotifier {
  // stage: 'intro' | 'quiz' | 'result'
  String _stage = 'intro';

  final Map<String, int> _answers = {};
  int _currentIndex = 0;

  // Result fields (populated after quiz)
  int    _score       = 0;
  String _level       = '';
  Color  _levelColor  = Colors.white;
  String _levelKey    = '';
  Map<String, double> _categoryScores = {};

  // Getters
  String get stage         => _stage;
  int    get currentIndex  => _currentIndex;
  int    get score         => _score;
  String get level         => _level;
  Color  get levelColor    => _levelColor;
  String get levelKey      => _levelKey;
  Map<String, double> get categoryScores => _categoryScores;
  Map<String, int>    get answers        => Map.unmodifiable(_answers);

  void startQuiz() {
    _stage        = 'quiz';
    _answers.clear();
    _currentIndex = 0;
    notifyListeners();
  }

  // Returns true when quiz is complete
  bool answer(String questionId, int optionIndex, List<dynamic> allQuestions) {
    _answers[questionId] = optionIndex;

    if (_currentIndex < allQuestions.length - 1) {
      _currentIndex++;
      notifyListeners();
      return false;
    } else {
      _computeResult(allQuestions);
      return true;
    }
  }

  void _computeResult(List<dynamic> questions) {
    final total = _answers.values.fold(0, (a, b) => a + b);
    final maxPossible = questions.length * 3;
    _score = ((total / maxPossible) * 100).round();

    // Category breakdown
    final Map<String, List<int>> cats = {};
    for (final q in questions) {
      final cat = q.category as String;
      final val = _answers[q.id] ?? 0;
      cats[cat] = [...(cats[cat] ?? []), val];
    }
    _categoryScores = {
      for (final e in cats.entries)
        e.key: e.value.fold(0, (a, b) => a + b) / (e.value.length * 3),
    };

    if (_score < 25) {
      _level = 'Minimal';  _levelColor = const Color(0xFF10B981); _levelKey = 'minimal';
    } else if (_score < 50) {
      _level = 'Mild';     _levelColor = const Color(0xFFF59E0B); _levelKey = 'mild';
    } else if (_score < 75) {
      _level = 'Moderate'; _levelColor = const Color(0xFFF97316); _levelKey = 'moderate';
    } else {
      _level = 'Severe';   _levelColor = const Color(0xFFF43F5E); _levelKey = 'severe';
    }

    _stage = 'result';
    notifyListeners();
  }

  void reset() {
    _stage        = 'intro';
    _answers.clear();
    _currentIndex = 0;
    _score        = 0;
    _level        = '';
    _categoryScores = {};
    notifyListeners();
  }
}
