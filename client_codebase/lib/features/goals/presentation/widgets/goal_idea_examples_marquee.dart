import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:scope_design/scope_design.dart';

class GoalIdeaExamplesMarquee extends StatelessWidget {
  const GoalIdeaExamplesMarquee({super.key});

  static const double _rowHeight = 24;

  static const List<String> _examples = [
    'Run a 5K',
    'Read 12 books this year',
    'Learn Spanish',
    'Meditate daily',
    r'Save $5000',
    'Wake up at 6 AM',
    'Drink 2L of water',
    'Write a novel',
    'Lose 10 kg',
    'Build a side project',
    'Learn to cook',
    'Quit sugar',
    'Walk 10k steps',
    'Learn guitar',
    'Finish a marathon',
    'Journal every day',
    'Sleep 8 hours',
    'Travel to Japan',
    'Learn to draw',
    'Pay off debt',
    'Read the Bible',
    'Do 100 push-ups',
    'Start a business',
    'Learn chess',
    'Plant a garden',
    'Practice gratitude',
    'Master touch typing',
    'Learn photography',
    'Visit 5 countries',
    'Run a half marathon',
    'Learn to swim',
    'Bench press my bodyweight',
    'Do a pull-up',
    'Hold a 2 minute plank',
    'Stretch every morning',
    'Cycle 100 km',
    'Hike a mountain',
    'Try yoga',
    'Eat more vegetables',
    'Cook one new recipe a week',
    'Learn to bake bread',
    'Cut down on screen time',
    'Finish my degree',
    'Learn calculus',
    'Take an online course',
    'Learn to code',
    'Build an app',
    'Contribute to open source',
    'Get a promotion',
    'Switch careers',
    'Update my resume',
    'Learn public speaking',
    'Give a TED-style talk',
    'Network with 50 people',
    'Find a mentor',
    'Save 6 months of expenses',
    'Build an emergency fund',
    'Invest monthly',
    'Pay off my credit card',
    'Buy a house',
    'Track every expense',
    'Donate to charity monthly',
    'Volunteer once a month',
    'Call family weekly',
    'Reconnect with old friends',
    'Plan a surprise for my partner',
    'Go on more dates',
    'Host a dinner party',
    'Join a club',
    'Make 3 new friends',
    'Declutter my home',
    'Organize my closet',
    'Adopt minimalism',
    'Recycle more',
    'Reduce plastic use',
    'Bike to work',
    'Try meditation for 30 days',
    'Practice deep breathing',
    'See a therapist',
    'Keep a mood journal',
    'Quit social media',
    'Read poetry',
    'Watch fewer TV shows',
    'Learn a magic trick',
    "Solve a Rubik's cube",
    'Learn calligraphy',
    'Paint a portrait',
    'Sell artwork online',
    'Start a podcast',
    'Write a blog',
    'Publish a short story',
    'Learn to dance',
    'Sing in public',
    'Write a song',
    'Learn piano',
    'Take a road trip',
    'See the northern lights',
    'Visit a national park',
    'Go camping',
    'Learn first aid',
  ];

  @override
  Widget build(BuildContext context) {
    final row1 = <String>[];
    final row2 = <String>[];
    final row3 = <String>[];
    for (var i = 0; i < _examples.length; i++) {
      switch (i % 3) {
        case 0:
          row1.add(_examples[i]);
        case 1:
          row2.add(_examples[i]);
        case _:
          row3.add(_examples[i]);
      }
    }

    final color = Theme.of(
      context,
    ).extension<AppColors>()!.getColor(AppColorType.textLight);
    final style = (Theme.of(context).textTheme.bodyMedium ?? const TextStyle())
        .copyWith(color: color);

    return IgnorePointer(
      child: Column(
        children: [
          _buildRow(row1, velocity: -25, style: style),
          const SizedBox(height: AppSpacing.sm),
          _buildRow(row2, velocity: -18, style: style),
          const SizedBox(height: AppSpacing.sm),
          _buildRow(row3, velocity: -22, style: style),
        ],
      ),
    );
  }

  Widget _buildRow(
    List<String> items, {
    required double velocity,
    required TextStyle style,
  }) {
    final text = '•     ${items.join('     •     ')}     ';
    return SizedBox(
      height: _rowHeight,
      child: Marquee(
        text: text,
        style: style,
        velocity: velocity,
        showFadingOnlyWhenScrolling: false,
      ),
    );
  }
}
