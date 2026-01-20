const List<String> demoTopics = [
  'Anxiety',
  'Loneliness',
  'Emptiness',
  'Relationship pain',
  'Burnout',
  'Grief',
  'Fear',
];

const List<String> demoNeeds = [
  'Peace',
  'Direction',
  'Hope',
  'Strength',
  'Healing',
  'Purpose',
];

const List<String> demoPaces = ['Gentle', 'Balanced', 'Deep'];

const List<String> crisisKeywords = [
  'suicide',
  'kill myself',
  'end it',
  'end my life',
  'no reason to live',
  'can’t go on',
  "can't go on",
  'self harm',
  'self-harm',
  'die today',
];

const Map<String, dynamic> demoDailyMessage = {
  'stage': 'Clarity',
  'title': 'A steady next step',
  'body': 'You don’t have to solve everything today. Take one honest step, then another.',
  'reflectionPrompt': 'What is one small step that feels doable today?',
  'reveal': {
    'level0': 'You don’t have to solve everything today. Take one honest step, then another.',
    'level1': 'Steady steps build a grounded life. You are not behind — you are becoming.',
    'level2': 'Words of Life: “Let your heart be steady; you are not alone in this step.”',
    'level3': 'Bible (Isaiah 41:10): “Do not fear, for I am with you; do not be dismayed, for I am your God.”',
  }
};

const List<Map<String, dynamic>> demoPaths = [
  {
    'title': 'From Lost to Grounded',
    'description': 'A 7-day path to slow down, breathe, and regain clarity.',
    'isUnlocked': true,
    'daysCount': 7,
    'days': [
      {
        'day': 1,
        'title': 'Breathe and name it',
        'body': 'Pause. Breathe. Name one feeling without judgment.',
        'prompt': 'What feeling needs a name right now?',
        'reveal': {
          'level0': 'Pause and name one feeling without judgment.',
          'level1': 'Naming your feeling is a courageous first step.',
          'level2': 'Words of Life: “A calm heart makes space for truth.”',
          'level3': 'Bible (Psalm 46:10): “Be still, and know that I am God.”',
        }
      },
    ]
  },
  {
    'title': 'From Anxious to Anchored',
    'description': 'Coming soon',
    'isUnlocked': false,
    'daysCount': 7,
    'days': []
  },
  {
    'title': 'From Hurt to Healing',
    'description': 'Coming soon',
    'isUnlocked': false,
    'daysCount': 7,
    'days': []
  }
];
