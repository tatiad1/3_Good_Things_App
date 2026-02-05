import 'package:flutter/material.dart';
import 'GoalScreen.dart';
import '../services/hive_service.dart'; // save user's choice

class EmojiPicker extends StatefulWidget {
  const EmojiPicker({super.key});

  @override
  State<EmojiPicker> createState() => _EmojiPickerState();
}

class _EmojiPickerState extends State<EmojiPicker> {
  int selectedEmojiIndex = -1;

  // Your image paths
  final List<String> emojiImages = [
    'assets/images/smile.png',
    'assets/images/sad.png',
    'assets/images/neutral.png',
    'assets/images/angry.png',
    'assets/images/overwhelmed.png',
  ];

  bool get _canProceed => selectedEmojiIndex != -1; // only allow Next if selected

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF739086),
      body: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: screenHeight * 0.5,
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(40, 30, 40, 20),
          decoration: const BoxDecoration(
            color: Color(0xFFF6F8F7),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Title + subtitle
              Column(
                children: const [
                  Text(
                    'How are you feeling today?',
                    style: TextStyle(
                      fontFamily: 'Delius',
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Choose the emoji that fits your mood',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      color: Color(0xFF6C8571),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              // Emoji picker
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) => _emojiItem(index)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(2, (index) => _emojiItem(index + 3)),
                  ),
                ],
              ),

              // Next button
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: _canProceed
                      ? () {
                    // Save the chosen emoji for today
                    HiveService.dailyBox.put(
                        'todayEmoji', emojiImages[selectedEmojiIndex]);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GoalScreen(),
                      ),
                    );
                  }
                      : null, // disabled if no emoji selected
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _canProceed
                        ? const Color(0xFF24524A)
                        : Colors.grey.shade400,
                    foregroundColor: const Color(0xFFF6F8F7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Circular emoji image button
  Widget _emojiItem(int index) {
    final bool isSelected = selectedEmojiIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedEmojiIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? const Color(0xFFE6EAE7) : Colors.white,
          border: Border.all(
            color: isSelected ? const Color(0xFF24524A) : const Color(0xFFB0C0BA),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Image.asset(
            emojiImages[index],
            width: 65,
            height: 65,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
