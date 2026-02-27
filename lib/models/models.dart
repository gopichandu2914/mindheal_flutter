import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────
// Breath Exercise
// ─────────────────────────────────────────────────────────────────────
class BreathExercise {
  final String id;
  final String label;
  final String emoji;
  final int    minutes;
  final Color  color;
  final int    inhale;
  final int    hold;
  final int    exhale;
  final String desc;

  const BreathExercise({
    required this.id,
    required this.label,
    required this.emoji,
    required this.minutes,
    required this.color,
    required this.inhale,
    required this.hold,
    required this.exhale,
    required this.desc,
  });
}

// ─────────────────────────────────────────────────────────────────────
// Ambient Sound
// ─────────────────────────────────────────────────────────────────────
class AmbientSound {
  final String id;
  final String name;
  final String emoji;

  const AmbientSound({
    required this.id,
    required this.name,
    required this.emoji,
  });
}

// ─────────────────────────────────────────────────────────────────────
// Music Track
// ─────────────────────────────────────────────────────────────────────
class MusicTrack {
  final String id;
  final String name;
  final String desc;
  final String duration;
  final int    durationSec;
  final String icon;
  final Color  color;

  const MusicTrack({
    required this.id,
    required this.name,
    required this.desc,
    required this.duration,
    required this.durationSec,
    required this.icon,
    required this.color,
  });
}

// ─────────────────────────────────────────────────────────────────────
// Sleep Story
// ─────────────────────────────────────────────────────────────────────
class SleepStory {
  final String id;
  final String title;
  final String narrator;
  final String duration;
  final int    durationSec;
  final String emoji;
  final Color  color;
  final String preview;
  final String fullText;

  const SleepStory({
    required this.id,
    required this.title,
    required this.narrator,
    required this.duration,
    required this.durationSec,
    required this.emoji,
    required this.color,
    required this.preview,
    required this.fullText,
  });
}

// ─────────────────────────────────────────────────────────────────────
// Learn
// ─────────────────────────────────────────────────────────────────────
class LearnChapter {
  final String id;
  final String title;
  final String duration;
  final String content;

  const LearnChapter({
    required this.id,
    required this.title,
    required this.duration,
    required this.content,
  });
}

class LearnCourse {
  final String          id;
  final String          title;
  final String          desc;
  final Color           color;
  final String          icon;
  final List<LearnChapter> chapters;

  const LearnCourse({
    required this.id,
    required this.title,
    required this.desc,
    required this.color,
    required this.icon,
    required this.chapters,
  });
}

// ─────────────────────────────────────────────────────────────────────
// Test
// ─────────────────────────────────────────────────────────────────────
class TestQuestion {
  final String       id;
  final String       category;
  final String       text;
  final List<String> options;

  const TestQuestion({
    required this.id,
    required this.category,
    required this.text,
    required this.options,
  });
}
