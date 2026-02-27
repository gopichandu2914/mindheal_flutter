import 'package:flutter/material.dart';
import '../models/models.dart';
import '../theme.dart';

// ─────────────────────────────────────────────────────────────────────
// All static app data in one place
// ─────────────────────────────────────────────────────────────────────
class AppData {
  AppData._();

  // ── Breath Exercises ────────────────────────────────────────────────
  static const List<BreathExercise> breathExercises = [
    BreathExercise(
      id: 'anxiety', label: 'Anxiety', emoji: '😰', minutes: 2,
      color: AppColors.purple, inhale: 4, hold: 0, exhale: 6,
      desc: 'Extended exhale to calm anxiety',
    ),
    BreathExercise(
      id: 'anger', label: 'Anger', emoji: '😤', minutes: 3,
      color: AppColors.rose, inhale: 4, hold: 4, exhale: 4,
      desc: 'Box breathing to cool anger',
    ),
    BreathExercise(
      id: 'irritation', label: 'Irritation', emoji: '😠', minutes: 3,
      color: AppColors.orange, inhale: 4, hold: 2, exhale: 6,
      desc: 'Slow breathing for irritation',
    ),
    BreathExercise(
      id: 'sadness', label: 'Sadness', emoji: '😢', minutes: 3,
      color: AppColors.blue, inhale: 5, hold: 0, exhale: 5,
      desc: 'Gentle rhythm to soothe sadness',
    ),
    BreathExercise(
      id: 'fear', label: 'Fear', emoji: '😨', minutes: 3,
      color: AppColors.cyan, inhale: 4, hold: 7, exhale: 8,
      desc: '4-7-8 technique for instant calm',
    ),
    BreathExercise(
      id: 'worry', label: 'Worry', emoji: '😟', minutes: 4,
      color: AppColors.green, inhale: 6, hold: 2, exhale: 8,
      desc: 'Long exhale dissolves worry',
    ),
  ];

  // ── Ambient Sounds ──────────────────────────────────────────────────
  static const List<AmbientSound> ambientSounds = [
    AmbientSound(id: 'rain',       name: 'Rain',           emoji: '🌧️'),
    AmbientSound(id: 'ocean',      name: 'Ocean Waves',    emoji: '🌊'),
    AmbientSound(id: 'fire',       name: 'Crackling Fire', emoji: '🔥'),
    AmbientSound(id: 'forest',     name: 'Forest Birds',   emoji: '🌲'),
    AmbientSound(id: 'thunder',    name: 'Thunderstorm',   emoji: '⛈️'),
    AmbientSound(id: 'wind',       name: 'Gentle Wind',    emoji: '💨'),
    AmbientSound(id: 'cafe',       name: 'Coffee Shop',    emoji: '☕'),
    AmbientSound(id: 'whitenoise', name: 'White Noise',    emoji: '📻'),
  ];

  // ── Music Tracks ────────────────────────────────────────────────────
  static const List<MusicTrack> musicTracks = [
    MusicTrack(
      id: 'm1', name: 'Sweet Sleep', icon: '🌙', color: AppColors.indigo,
      desc: 'Soft binaural beats for deep rest',
      duration: '15:09', durationSec: 909,
    ),
    MusicTrack(
      id: 'm2', name: 'Ambient Calm', icon: '🔔', color: AppColors.purple,
      desc: 'Gentle bells and flute melodies',
      duration: '12:22', durationSec: 742,
    ),
    MusicTrack(
      id: 'm3', name: 'Morning Rise', icon: '🌅', color: AppColors.amber,
      desc: 'Uplifting tones to start fresh',
      duration: '8:45', durationSec: 525,
    ),
    MusicTrack(
      id: 'm4', name: 'Deep Focus', icon: '🧠', color: AppColors.blue,
      desc: 'Alpha wave concentration music',
      duration: '20:00', durationSec: 1200,
    ),
    MusicTrack(
      id: 'm5', name: 'Ocean Drift', icon: '🌊', color: AppColors.cyan,
      desc: 'Oceanic soundscape for peace',
      duration: '18:30', durationSec: 1110,
    ),
    MusicTrack(
      id: 'm6', name: 'Forest Walk', icon: '🌲', color: AppColors.green,
      desc: 'Nature sounds and soft piano',
      duration: '14:15', durationSec: 855,
    ),
    MusicTrack(
      id: 'm7', name: 'Starlight', icon: '✨', color: Color(0xFFA855F7),
      desc: 'Cosmic ambient for deep meditation',
      duration: '22:00', durationSec: 1320,
    ),
    MusicTrack(
      id: 'm8', name: 'Rain Therapy', icon: '🌧️', color: AppColors.teal,
      desc: 'Rain and piano for emotional healing',
      duration: '16:40', durationSec: 1000,
    ),
  ];

  // ── Sleep Stories ───────────────────────────────────────────────────
  static const List<SleepStory> sleepStories = [
    SleepStory(
      id: 's1',
      title: 'Adventures of Tim Boy',
      narrator: 'Soft narration',
      duration: '18 min',
      durationSec: 1080,
      emoji: '🏕️',
      color: Color(0xFF6366F1),
      preview: 'A young boy ventures into an enchanted forest where trees whisper lullabies...',
      fullText: '''Close your eyes and take a deep breath...

Deep in a valley wrapped in silver mist, there lived a curious boy named Tim. Every night, when the moon rose above the ancient oak tree outside his window, Tim would slip on his worn leather boots and follow the path into the whispering forest.

The trees here were old — older than memory — and their leaves shimmered with a soft golden light that had no earthly source. Tim knew this forest. He had been coming here since he was very small, guided by the faint tinkling sound that always seemed to drift just ahead of him.

Tonight, the air was cool and sweet, carrying the scent of pine and distant rain. Tim walked slowly, his footsteps soft on the mossy ground. Above him, the stars appeared one by one, like shy friends peeking through a dark curtain.

He came to the stream — his favourite spot. The water moved so gently here, barely a whisper over smooth stones. Tim sat down on the soft bank and listened. The stream sang a quiet song, a lullaby without words, felt more than heard.

A firefly blinked nearby. Then another. Soon the whole bank was dotted with tiny lights, floating up into the darkness like slow sparks from a warm fire.

Tim lay back in the soft grass and watched them rise. His breathing slowed... deep and easy... matching the rhythm of the stream.

The forest was safe. The night was kind. And Tim, warm and still, felt sleep begin to wrap around him like a favourite blanket...

Let your eyes grow heavy now. Feel the soft grass beneath you. Hear the stream. Watch the fireflies rise...

You are safe. You are warm. You can rest...''',
    ),
    SleepStory(
      id: 's2',
      title: 'The Moonlit Garden',
      narrator: 'Gentle narration',
      duration: '15 min',
      durationSec: 900,
      emoji: '🌸',
      color: Color(0xFF14B8A6),
      preview: 'A secret garden blooms only at night, where flowers glow and a breeze carries you to sleep...',
      fullText: '''Let your body soften now, and follow me into the moonlit garden...

Beyond the old stone wall at the edge of your grandmother's house, there is a gate. It is small and green, half-hidden by climbing roses. You have passed it a hundred times but never opened it — until tonight.

You press the latch and the gate swings open without a sound.

Inside, the garden is extraordinary. It is larger than it should be — stretching out under the night sky in every direction, filled with flowers that glow with their own gentle light. Pale blues and soft whites and the faintest lavender, like a dream made into petals.

The air here is warm and fragrant. You breathe in slowly and something inside you loosens — tension you didn't know you were holding.

You walk the winding path. Fireflies drift between the flowers. A small fountain bubbles at the centre of the garden, its sound a steady, soothing rhythm.

You sit at the fountain's edge. The water is silver in the moonlight. You watch it fall, over and over, in the same gentle arc. Your breathing matches it without effort.

The flowers around you seem to lean in, as if to listen. The night is absolutely still.

You are completely safe here. Nothing needs your attention. Nothing needs solving or deciding.

Just this fountain. Just these flowers. Just this quiet, perfect moment...

Let your thoughts drift away like petals on water. Let your body grow heavy and warm.

The garden holds you. The night holds you.

Sleep, now. Gently, peacefully, sleep...''',
    ),
    SleepStory(
      id: 's3',
      title: 'The Old Lighthouse Keeper',
      narrator: 'Calm narration',
      duration: '20 min',
      durationSec: 1200,
      emoji: '🏠',
      color: Color(0xFF3B82F6),
      preview: 'An old keeper tends his lighthouse while the waves lull you into the deepest sleep...',
      fullText: '''Settle in and let yourself grow comfortable...

At the edge of a rocky cliff overlooking the endless sea, there stands a lighthouse. It has stood there for a hundred years, its light sweeping slowly through the dark in a rhythm as old and steady as breathing.

Inside, an old keeper named Elias tends the light. He is a quiet man, weathered by salt and wind, with kind eyes and slow, deliberate movements. Every evening he climbs the spiral stairs, checks the lens, and then settles into his worn armchair by the window to watch the sea.

Tonight the sea is calm. Long, slow swells roll in from the horizon, each one catching the moonlight for a moment before folding quietly onto the rocks below.

Elias has watched the sea for so long that its rhythms have become his own. His breathing is deep and slow. His heartbeat is unhurried. He has nowhere to be and nothing to worry about. The light turns. The sea breathes. The stars wheel slowly overhead.

He hums an old sailor's tune, barely more than a murmur.

You are sitting beside him in a second armchair, wrapped in a soft blanket that smells of cedar and the sea. You watch the water together in comfortable silence.

A wave comes in. You breathe in.
The wave pulls back. You breathe out.

In. Out. In. Out.

The lighthouse beam sweeps past. Once. Again. Again.

Your eyes are heavy. The blanket is warm. The sound of the sea is all around you, constant and kind.

Elias smiles without looking at you. He knows you are nearly asleep.

"Rest now," he says softly. "I'll keep watch."

And you know he will. And so you let go, and sink, gently and completely, into sleep...''',
    ),
    SleepStory(
      id: 's4',
      title: 'Pollyanna\'s Meadow',
      narrator: 'Warm narration',
      duration: '16 min',
      durationSec: 960,
      emoji: '🌻',
      color: Color(0xFFF59E0B),
      preview: 'Join Pollyanna in a golden meadow where every flower holds a tiny joy and gratitude brings sleep...',
      fullText: '''Take one long, slow breath, and let your shoulders drop...

Pollyanna skips along a path through a meadow so golden it seems to be made of late afternoon light itself. The grass is long and soft, brushing her knees as she walks, and everywhere she looks, there is something to be glad about.

There is a butterfly resting on a tall stem — such perfect wings, like little painted windows. There is a bumblebee moving slowly from flower to flower, unhurried and deliberate, as if she has all the time in the world. There is the smell of warm earth and honey and something green and alive.

Pollyanna finds her favourite spot: a shallow dip in the meadow, hidden from the path, where the grass is especially soft. She lies down and looks up at the sky.

The clouds are enormous and slow. She watches them change their shapes — a ship, a bear, a mountain range dissolving into nothing.

She begins the Glad Game, as she always does.

She is glad for the soft grass beneath her.
She is glad for the warm sun on her face.
She is glad for the sound of bees, steady and peaceful.
She is glad for this meadow, this moment, this quiet.

One by one, the things she is glad for float up and away like dandelion seeds, each one lifting something heavy from her chest.

She is breathing slowly now. The sun is gentle on her closed eyes. The meadow holds her.

Let yourself play the Glad Game. What are you glad for, right now, in this moment?

Let each thought rise and drift away.

And now, just rest. The meadow is warm. The sky is wide. You are completely, peacefully at peace...''',
    ),
    SleepStory(
      id: 's5',
      title: 'The Cloud Shepherd',
      narrator: 'Dreamy narration',
      duration: '14 min',
      durationSec: 840,
      emoji: '☁️',
      color: Color(0xFF8B5CF6),
      preview: 'A gentle shepherd tends her flock of clouds high above the world and invites you to float among them...',
      fullText: '''Close your eyes and imagine yourself rising, gently, above the world...

High above the hills and fields and rivers, where the air is cool and clean and impossibly blue, a woman named Mira tends her flock of clouds. Each morning she wakes in her little house at the top of the highest hill and opens her door to find them there — her clouds — waiting patiently in every shape and size.

There are fat, round ones like enormous pillows. There are thin, wispy ones that drift like scarves. There are tall ones that build into castles and dissolve before you can explore them.

Mira knows each one. She moves among them with gentle hands, guiding the lost ones back, watching over the restless ones until they calm.

Today she invites you to walk with her.

You step out into the sky. The clouds are soft beneath your feet — softer than anything you have felt, giving slightly with each step, like the most luxurious mattress ever made.

You lie down on the largest cloud. It wraps around you perfectly. The sky above is the deepest, most peaceful blue.

The world is far below. The noise, the rush, the worry — all of it is too small to see from here.

Up here there is only the wind, barely a breath, and the slow, patient drift of the clouds.

Mira sits nearby, watching her flock. She hums softly.

You close your eyes. You are floating. The cloud carries you.

Let go of every thought. Let the cloud carry them away.

You are floating, drifting, sinking gently into the deepest rest...''',
    ),
    SleepStory(
      id: 's6',
      title: 'River of Stars',
      narrator: 'Deep narration',
      duration: '17 min',
      durationSec: 1020,
      emoji: '🌌',
      color: Color(0xFF06B6D4),
      preview: 'Follow the river of stars across the night sky, where ancient constellations tell stories of rest...',
      fullText: '''Let your breathing slow, and turn your face toward the night sky...

In a world where the sky and the sea have always been mirrors of each other, there runs a river made entirely of stars. The old people called it the Sky River, and they said that every night, if you watched carefully from the right place, you could see it flowing — slowly, endlessly — from horizon to horizon.

You have found the right place. It is a hillside above the world, carpeted in cool soft grass, with nothing above you but the open sky.

The river of stars is extraordinary tonight. You can see the individual stars moving — not quickly, never quickly — just the faintest drift, like the movement of a deep and gentle current.

You watch a star travel across your field of view. It takes the longest time. You follow it with your eyes, and as you do, your thoughts begin to slow to match its pace.

There is no hurry here. There never has been. The stars have always moved at this speed, and always will.

You find a group of three stars close together. The middle one is slightly brighter. You watch the three of them, and as you watch, your breathing deepens, and your body sinks more completely into the hillside beneath you.

The night is warm. The grass is soft. The stars are numberless.

You are very small, and this thought, instead of frightening you, fills you with the most enormous peace. You are small, and the universe is immense and ancient and unhurried.

You don't need to do anything. You don't need to be anything.

Just watch the river flow. Just breathe. Just be.

The stars will keep moving long after you are asleep.

Let that thought carry you down, gently, into the dark and restful deep...''',
    ),
  ];

  // ── Learn Courses ───────────────────────────────────────────────────
  static const List<LearnCourse> learnCourses = [
    LearnCourse(
      id: 'core',
      title: 'Core Concepts',
      desc: 'All the essentials you need to know about mental wellness',
      color: AppColors.purple,
      icon: '🧭',
      chapters: [
        LearnChapter(
          id: 'c1', title: 'What is Mental Health?', duration: '5 min',
          content: 'Mental health includes our emotional, psychological, and social well-being. It affects how we think, feel, and act. It also helps determine how we handle stress, relate to others, and make choices.\n\nGood mental health is not just the absence of mental health problems. Being mentally healthy means being in a state of well-being where you feel good about yourself and can function effectively in your daily life.',
        ),
        LearnChapter(
          id: 'c2', title: 'The Mind-Body Connection', duration: '6 min',
          content: 'Your mental and physical health are deeply connected. When you experience emotional stress, it manifests physically — muscle tension, headaches, fatigue. Conversely, physical illness can trigger depression and anxiety.\n\nThe vagus nerve connects your brain to many organs. Deep breathing activates this nerve, triggering the parasympathetic nervous system — your rest and digest response, countering the fight or flight stress response.',
        ),
        LearnChapter(
          id: 'c3', title: 'Stress & the Nervous System', duration: '7 min',
          content: 'Stress is your body\'s response to any demand or threat. When you sense danger, your nervous system floods your body with stress hormones — adrenaline and cortisol.\n\nChronic stress keeps your body in constant alertness, leading to wear and tear. Learning to regulate your nervous system is one of the most powerful skills for mental wellness.',
        ),
        LearnChapter(
          id: 'c4', title: 'Building Resilience', duration: '8 min',
          content: 'Resilience is the ability to bounce back from adversity. It\'s not something you either have or don\'t — it\'s a set of skills anyone can develop.\n\nKey factors include maintaining good relationships, accepting change as part of life, developing realistic goals, taking decisive actions, and maintaining a hopeful outlook.',
        ),
      ],
    ),
    LearnCourse(
      id: 'depression',
      title: 'Overcoming Depression',
      desc: 'An interactive course with theory and practice',
      color: AppColors.blue,
      icon: '🌤️',
      chapters: [
        LearnChapter(
          id: 'd1', title: 'Understanding Depression', duration: '6 min',
          content: 'Depression is more than sadness. It\'s a complex mood disorder affecting how you feel, think, and handle daily activities. It involves changes in brain chemistry — serotonin, dopamine, and norepinephrine.\n\nSymptoms include persistent sadness, loss of interest, changes in appetite and sleep, difficulty concentrating, and feelings of worthlessness.',
        ),
        LearnChapter(
          id: 'd2', title: 'Cognitive Patterns', duration: '7 min',
          content: 'Depression distorts your thinking. Aaron Beck identified cognitive distortions — automatic negative thoughts that feel real but are biased. Common ones: all-or-nothing thinking, overgeneralization, mental filtering, catastrophizing.\n\nRecognizing these patterns is the first step to changing them. CBT is effective precisely because it targets these distorted thought patterns.',
        ),
        LearnChapter(
          id: 'd3', title: 'Behavioral Activation', duration: '8 min',
          content: 'Depression creates a vicious cycle: you feel bad, do less, get fewer positive experiences, feel worse. Behavioral activation breaks this by getting you to act first — even when you don\'t feel like it.\n\nStart small: a 5-minute walk, calling a friend, cooking a meal. Track activities and mood. Gradually increase meaningful activity.',
        ),
        LearnChapter(
          id: 'd4', title: 'Building a Recovery Plan', duration: '9 min',
          content: 'Recovery from depression is possible. A comprehensive plan includes professional treatment, lifestyle changes, social support, and self-compassion.\n\nExercise can be as effective as antidepressants for mild to moderate depression, releasing endorphins and promoting neuroplasticity.',
        ),
      ],
    ),
    LearnCourse(
      id: 'harmony',
      title: 'Personal Harmony',
      desc: 'An interactive course with theory and practice',
      color: AppColors.teal,
      icon: '☯️',
      chapters: [
        LearnChapter(
          id: 'h1', title: 'The Art of Self-Compassion', duration: '6 min',
          content: 'Self-compassion means treating yourself with the kindness you\'d show a good friend. Three components: self-kindness, common humanity (suffering is universal), and mindfulness.\n\nResearch shows self-compassion strongly links to emotional resilience, life satisfaction, and lower rates of anxiety and depression.',
        ),
        LearnChapter(
          id: 'h2', title: 'Mindfulness Fundamentals', duration: '7 min',
          content: 'Mindfulness is paying purposeful, non-judgmental attention to the present moment. It\'s not about clearing your mind — it\'s about observing thoughts and feelings without getting caught up in them.\n\nRegular mindfulness practice changes brain structure. Even 10 minutes daily shows measurable benefits after 8 weeks.',
        ),
        LearnChapter(
          id: 'h3', title: 'Emotional Regulation', duration: '8 min',
          content: 'Emotional regulation is your ability to manage and respond to emotional experiences. It involves identifying emotions, understanding their causes, accepting them, and choosing how to respond rather than react.\n\nDBT offers powerful tools: opposite action, check the facts, and TIPP — Temperature, Intense exercise, Paced breathing, Paired muscle relaxation.',
        ),
        LearnChapter(
          id: 'h4', title: 'Creating Daily Rituals', duration: '5 min',
          content: 'Rituals create predictability and meaning. A morning ritual including movement, mindfulness, and intention-setting can anchor your entire day.\n\nStart by anchoring new habits to existing ones (habit stacking). Keep it simple — 2 minutes of deep breathing after morning coffee. Consistency beats duration.',
        ),
      ],
    ),
  ];

  // ── Test Questions ──────────────────────────────────────────────────
  static const List<TestQuestion> testQuestions = [
    TestQuestion(
      id: 'q1', category: 'Depression',
      text: 'Over the past 2 weeks, how often have you felt little interest or pleasure in doing things?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q2', category: 'Depression',
      text: 'How often have you felt down, depressed, or hopeless?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q3', category: 'Sleep',
      text: 'How often have you had trouble sleeping or been sleeping too much?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q4', category: 'Energy',
      text: 'How often have you felt tired or had little energy?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q5', category: 'Appetite',
      text: 'How often have you had poor appetite or been overeating?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q6', category: 'Confidence',
      text: 'How often have you felt bad about yourself or that you have let yourself down?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q7', category: 'Focus',
      text: 'How often have you had trouble concentrating on things?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q8', category: 'Anxiety',
      text: 'How often have you felt nervous, anxious, or on edge?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q9', category: 'Anxiety',
      text: 'How often have you been unable to stop or control worrying?',
      options: ['Not at all', 'Several days', 'More than half the days', 'Nearly every day'],
    ),
    TestQuestion(
      id: 'q10', category: 'Social',
      text: 'How much have these problems made it difficult to work or get along with people?',
      options: ['Not difficult at all', 'Somewhat difficult', 'Very difficult', 'Extremely difficult'],
    ),
  ];

  // ── Test Suggestions ────────────────────────────────────────────────
  static const Map<String, Map<String, List<String>>> suggestions = {
    'minimal': {
      'tracks': ['Morning Rise', 'Deep Focus'],
      'tips': [
        'Practice daily gratitude journaling',
        'Stay socially connected with loved ones',
        'Keep up your healthy sleep habits',
        'Try 5 minutes of morning meditation',
      ],
    },
    'mild': {
      'tracks': ['Ambient Calm', 'Sweet Sleep'],
      'tips': [
        '10 minutes of meditation daily',
        'Exercise at least 3 times per week',
        'Limit screen time 1 hour before bed',
        'Try the 4-7-8 breathing exercise',
      ],
    },
    'moderate': {
      'tracks': ['Ocean Drift', 'Forest Walk', 'Rain Therapy'],
      'tips': [
        'Consider speaking with a therapist',
        'Practice daily breathing exercises',
        'Build a consistent sleep schedule',
        'Reduce caffeine and alcohol intake',
        'Start a mood journal',
      ],
    },
    'severe': {
      'tracks': ['Sweet Sleep', 'Ambient Calm', 'Starlight'],
      'tips': [
        'Reach out to a mental health professional',
        'Contact a helpline if you need immediate support',
        'Tell someone you trust how you are feeling',
        'Use breathing exercises daily',
        'Be patient — recovery takes time',
      ],
    },
  };
}
