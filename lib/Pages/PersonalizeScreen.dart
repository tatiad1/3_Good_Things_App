import 'package:flutter/material.dart';
import 'EmojiPicker.dart';
import '../services/hive_service.dart';

class PersonalizeScreen extends StatefulWidget {
  const PersonalizeScreen({super.key});

  @override
  State<PersonalizeScreen> createState() => _PersonalizeScreenState();
}

class _PersonalizeScreenState extends State<PersonalizeScreen> {
  int selectedColorIndex = -1; // -1 = none selected
  final TextEditingController _nameController = TextEditingController();

  final List<Color> themeColors = [
    Color(0xFF24524A),
    Color(0xFF780000),
    Color(0xFF003049),
    Color(0xFF560bad),
    Color(0xFFa3c9a8),
    Color(0xFFef233c),
    Color(0xFF669bbc),
    Color(0xFF5e548e),
    Color(0xFFe9c46a),
    Color(0xFFf4acb7),
    Color(0xFFe76f51),
    Color(0xFF5e548e),
  ];

  bool get _canProceed =>
      _nameController.text.trim().isNotEmpty && selectedColorIndex != -1;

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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              const Center(
                child: Text(
                  'Let’s personalize your experience',
                  style: TextStyle(
                    fontFamily: 'Delius',
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF24524A),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              Column(
                children: [
                  // Name input section
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF24524A), width: 1.5),
                    ),
                    child: TextField(
                      controller: _nameController,
                      onChanged: (_) {
                        setState(() {}); // update _canProceed
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'What should we call you?',
                        hintStyle: TextStyle(
                          fontSize: 17,
                          fontFamily: 'Poppins',
                          color: Color(0xFF24524A),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Theme color selection section
                  Container(
                    padding: const EdgeInsets.fromLTRB(25, 15, 25, 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF24524A), width: 1.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Choose a theme color:',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 17,
                            color: Color(0xFF24524A),
                          ),
                        ),
                        GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: themeColors.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 2.5,
                          ),
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedColorIndex = index;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: themeColors[index],
                                  borderRadius: BorderRadius.circular(13),
                                  border: Border.all(
                                    color: selectedColorIndex == index
                                        ? const Color(0xFF24524A)
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Next Button
              Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: _canProceed
                      ? () {
                    // Save to Hive
                    HiveService.dailyBox.put('username', _nameController.text.trim());
                    HiveService.dailyBox.put(
                        'themeColor', themeColors[selectedColorIndex].value);

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EmojiPicker(),
                      ),
                    );
                  }
                      : null, // disabled if name or color missing
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    _canProceed ? const Color(0xFF24524A) : Colors.grey.shade400,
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