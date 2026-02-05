import 'package:flutter/material.dart';
import 'InfoScreen.dart';
import 'package:goodthings/services/hive_service.dart';


class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),

            // App Icon
              Image.asset(
                'assets/images/GetStarted.png',
                width: 90,
              ),

              const SizedBox(height: 15),

              // Main Text
              const Text(
                'Three Good Things',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Delius',
                  fontSize: 33,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF24524A)
                ),
              ),

              const SizedBox(height: 10),

              // Small Description
              Text(
                'Build a positive habit by writing\nthree good things every day.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF739086),
                ),
              ),

              const Spacer(),

              // Get Started Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InfoScreen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF24524A), // Button background
                    foregroundColor:const Color(0xFFF6F8F7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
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
