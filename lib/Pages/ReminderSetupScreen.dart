import 'package:flutter/material.dart';
import 'FinishScreen.dart';
import '../services/hive_service.dart'; // save user's choice

class ReminderSetupScreen extends StatefulWidget {
  const ReminderSetupScreen({super.key});

  @override
  State<ReminderSetupScreen> createState() => _ReminderSetupScreenState();
}

class _ReminderSetupScreenState extends State<ReminderSetupScreen> {
  int selectedIndex = -1; // only ONE allowed

  final List<Map<String, String>> reminders = [
    {'label': 'Morning', 'icon': '🌅'},
    {'label': 'Afternoon', 'icon': '🌤️'},
    {'label': 'Evening', 'icon': '🌙'},
    {'label': 'No reminder', 'icon': '🚫'},
  ];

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
          padding: const EdgeInsets.fromLTRB(30, 25, 30, 20),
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
              // Title
              Column(
                children: const [
                  Text(
                    'Set a daily reminder',
                    style: TextStyle(
                      fontFamily: 'Delius',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'When should we remind you?',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 17,
                      color: Color(0xFF24524A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              // Reminder options
              Column(
                children: List.generate(reminders.length, (index) {
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index; // only one
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE6EAE7)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF24524A)
                              : const Color(0xFFB0C0BA),
                          width: isSelected ? 2 : 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            reminders[index]['icon']!,
                            style: const TextStyle(fontSize: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              reminders[index]['label']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF24524A),
                              ),
                            ),
                          ),
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: const Color(0xFF24524A),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),

              // Next button
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: selectedIndex != -1
                      ? () {
                    // Save selected reminder to Hive
                    HiveService.dailyBox.put(
                      'dailyReminder',
                      reminders[selectedIndex]['label'],
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FinishScreen(),
                      ),
                    );
                  }
                      : null, // disabled if nothing selected
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedIndex != -1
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
