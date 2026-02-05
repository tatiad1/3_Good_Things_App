import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import '../Pages/CalendarScreen.dart';
import '../services/hive_service.dart'; // make sure path is correct

class FinishScreen extends StatelessWidget {
  const FinishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch the username from Hive
    final String username = HiveService.dailyBox.get('username');

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),

              // App Logo
              Image.asset(
                'assets/images/GetStarted.png',
                width: 90,
              ),

              const SizedBox(height: 20),

              // Main phrase (2 lines, centered)
              Text(
                'Welcome $username',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Delius',
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF24524A),
                ),
              ),

              const SizedBox(height: 12),

              // Supporting text (2 lines)
              const Text(
                'Take a moment each day\nand notice the good things.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF739086),
                ),
              ),

              const Spacer(),

              // Go to Home button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF24524A),
                    foregroundColor: const Color(0xFFF6F8F7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Go to Home',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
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
}
