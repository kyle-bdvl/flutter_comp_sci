import "package:flutter/material.dart";

// create @ declare a class

class MoodItem {
  final String label;
  final Color colour;

  const MoodItem({
    required this.label,
    required this.colour,
  });
}

// Decalre the StatefulWidget State

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  // Declaring the list of MoodItem
  final List<MoodItem> _moods = const [
    MoodItem(label: 'sad', colour: Colors.blueAccent),
    MoodItem(label: 'happy', colour: Colors.greenAccent),
    MoodItem(colour: Colors.red, label: 'angry'),
  ];

  // Index of the mood currently selected in _moods.
  int _selectedIndex = 0;

  void _changeMood(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // initialize the first state of _moods
    final selectedMood = _moods[_selectedIndex];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Shows the mood that matches the currently selected index.
        Container(
          width: double.infinity,
          height: 120,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selectedMood.colour,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            selectedMood.label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: selectedMood.colour.computeLuminance() > 0.5
                  ? Colors.black
                  : Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // One tappable container per mood.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_moods.length, (index) {
            final mood = _moods[index];
            final bool isSelected = index == _selectedIndex;

            return GestureDetector(
              // _changeMood doesn't get executed during runtime. BUT ONLY When onTap nameless function gets execute then ONLY
              // _changeMood will execute;
              onTap: () {
                _changeMood(index);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: mood.colour,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? Colors.black : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Text(
                  mood.label,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: mood.colour.computeLuminance() > 0.5
                        ? Colors.black
                        : Colors.white,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
