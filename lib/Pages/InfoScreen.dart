import 'package:flutter/material.dart';
import 'PersonalizeScreen.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF739086), // same as GetStarted
      body: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: screenHeight * 0.5, // bottom half
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(40, 30, 40, 20),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8F7), // light, calm container
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // evenly space content
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top: title + points
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Center(
                    child: Text(
                      'What you can do here',
                      style: TextStyle(
                        fontFamily: 'Delius',
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF24524A),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  // Points list
                  SimplePoint(text: '⭐ Write 3 good things every day'),
                  SimplePoint(text: '🗓️ View past entries in a calendar'),
                  SimplePoint(text: '😊 Track your mood'),
                  SimplePoint(text: '📊 See your progress over time'),
                ],
              ),

              // Next button at bottom-right
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PersonalizeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF24524A),
                    foregroundColor: const Color(0xFFF6F8F7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('Next',
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                      )
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Bullet point widget
class SimplePoint extends StatelessWidget {
  final String text;

  const SimplePoint({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10), // flexible spacing
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 3),
            decoration: const BoxDecoration(
              color: Color(0xFF24524A),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF24524A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
