import 'package:flutter/material.dart';
import 'ReminderSetupScreen.dart';
import '../services/hive_service.dart'; // save user's choice

class GoalScreen extends StatefulWidget {
  const GoalScreen({super.key});

  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  // Example goals
  final List<String> goals = [
    'Write 3 good things daily',
    'Track my mood',
    'Improve my mindset',
    'See my progress',
    'Other',
  ];

  // Track selected goals
  final Set<int> selectedGoals = {};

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
              // Title
              Column(
                children: const [
                  Text(
                    'Select Your Goals',
                    style: TextStyle(
                      fontFamily: 'Delius',
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Choose one or more goals to focus on',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 17,
                      color: Color(0xFF24524A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              // List of goals
              Column(
                children: goals.asMap().entries.map((entry) {
                  int idx = entry.key;
                  String goal = entry.value;
                  bool isSelected = selectedGoals.contains(idx);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selectedGoals.remove(idx);
                        } else {
                          selectedGoals.add(idx);
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFE6EAE7) : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF24524A),
                          width: isSelected ? 2 : 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected ? Icons.check_circle : Icons.circle_outlined,
                            color: const Color(0xFF24524A),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              goal,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF24524A),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              // Next button
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: selectedGoals.isNotEmpty
                      ? () {
                    // Save selected goals in Hive
                    HiveService.dailyBox.put('selectedGoals', selectedGoals.toList());

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ReminderSetupScreen(),
                      ),
                    );
                  }
                      : null, // disabled if no goals selected
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedGoals.isNotEmpty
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
}
