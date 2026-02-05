import 'package:flutter/material.dart';
import '../services/hive_service.dart';
import '../services/day_utils.dart';
import 'CalendarScreen.dart';
import 'AccountScreen.dart';

class HomeScreen extends StatefulWidget {
  final DateTime? selectedDate;

  const HomeScreen({super.key, this.selectedDate});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime currentDate;
  late bool isToday;

  int selectedMoodIndex = -1;
  String quote = '';

  final List<String> emojiImages = [
    'assets/images/smile.png',
    'assets/images/sad.png',
    'assets/images/neutral.png',
    'assets/images/angry.png',
    'assets/images/overwhelmed.png',
  ];

  final List<TextEditingController> highlightControllers =
  List.generate(3, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();
    currentDate = widget.selectedDate ?? DateTime.now();
    isToday = isSameDayOnly(currentDate, DateTime.now());
    _loadDayData();
  }

  // String _dayKey(DateTime d) =>
  //     "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";

  void _loadDayData() {
    final box = HiveService.dailyBox;
    final key = dayKey(currentDate);

    if (!box.containsKey(key)) {
      box.put(key, {
        'mood': -1,
        'highlights': ['', '', ''],
        'quote': randomQuote(),
      });
    }

    final data = box.get(key);
    selectedMoodIndex = data['mood'];
    quote = data['quote'];

    for (int i = 0; i < 3; i++) {
      highlightControllers[i].text = data['highlights'][i];
    }
  }

  void _saveDayData() {
    if (!isToday) return;

    HiveService.dailyBox.put(dayKey(currentDate), {
      'mood': selectedMoodIndex,
      'highlights': highlightControllers.map((c) => c.text).toList(),
      'quote': quote,
    });
  }

  void _openHighlightEditor(int index) {
    final controller = TextEditingController(
      text: highlightControllers[index].text,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Write your good thing",
                style: TextStyle(
                  fontFamily: 'Delius',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF24524A),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                constraints: const BoxConstraints(maxHeight: 160),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xFF24524A)),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SingleChildScrollView(
                  child: TextField(
                    controller: controller,
                    autofocus: true,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Type here...",
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF24524A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      highlightControllers[index].text = controller.text;
                    });
                    _saveDayData();
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getGreeting(String username) {
    if (!isToday) {
      return "Your day: ${dayKey(currentDate)}";
    }

    final hour = DateTime.now().hour;
    if (hour < 12) return "Good Morning $username!";
    if (hour < 17) return "Good Afternoon $username!";
    return "Good Evening $username!";
  }

  Widget _dashedLine(double width) {
    const dashWidth = 8.0;
    const dashSpace = 5.0;
    final dashCount = (width / (dashWidth + dashSpace)).floor();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        dashCount,
            (_) => Container(
          width: dashWidth,
          height: 1,
          color: const Color(0xFFB0C0BA),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final username = HiveService.dailyBox.get('username') ?? 'User';
    final screenWidth = MediaQuery.of(context).size.width;

    final today = DateTime.now();
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final weekDays = List.generate(7, (i) => weekStart.add(Duration(days: i)));

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),

      // Drawer
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              height: 70,
              color: const Color(0xFFB0C0BA),
              alignment: Alignment.center,
              child: Image.asset('assets/images/GetStarted.png', width: 50),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFF24524A)),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading:
              const Icon(Icons.calendar_today, color: Color(0xFF24524A)),
              title: const Text('Calendar'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CalendarScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8F7),
        elevation: 0,
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon:
            const Icon(Icons.menu, size: 28, color: Color(0xFF24524A)),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          },
          child: Image.asset('assets/images/GetStarted.png', width: 50),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle,
                size: 28, color: Color(0xFF24524A)),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AccountScreen()),
              );
            },
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              const SizedBox(height: 10),

              Center(
                child: Column(
                  children: [
                    Text(
                      _getGreeting(username),
                      style: const TextStyle(
                        fontFamily: 'Delius',
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF24524A),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: screenWidth * 0.9,
                      child: _dashedLine(screenWidth * 0.9),
                    ),
                  ],
                ),
              ),


              // Show "This Week" only for today
              if (isToday)
                Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 20,),
                      const Text(
                        "This Week",
                        style: TextStyle(
                          fontFamily: 'Delius',
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF24524A),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: weekDays.map((d) {
                          final weekday = [
                            "Mon",
                            "Tue",
                            "Wed",
                            "Thu",
                            "Fri",
                            "Sat",
                            "Sun"
                          ][d.weekday - 1];
                          final isTodayCell = isSameDayOnly(d, today);
                          return Column(
                            children: [
                              Text(
                                weekday,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF24524A),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: isTodayCell
                                      ? const Color(0xFF24524A)
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  "${d.day}",
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: isTodayCell
                                        ? Colors.white
                                        : const Color(0xFF24524A),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: screenWidth * 0.9,
                        child: _dashedLine(screenWidth * 0.9),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 20),

              // Mood
              Center(
                child: Column(
                  children: [
                    Text(
                      isToday
                          ? "Today's Mood"
                          : "Past Mood",
                      style: TextStyle(
                        fontFamily: 'Delius',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF24524A),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(emojiImages.length, (index) {
                        final isSelected = index == selectedMoodIndex;
                        return GestureDetector(
                          onTap: isToday
                              ? () {
                            setState(() => selectedMoodIndex = index);
                            _saveDayData();
                          }
                              : null,
                          child: Container(
                            width: 55,
                            height: 55,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF24524A)
                                    : const Color(0xFFB0C0BA),
                                width: 1.5,
                              ),
                              color: Colors.white,
                            ),
                            padding: const EdgeInsets.all(6),
                            child: Image.asset(emojiImages[index]),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: screenWidth * 0.9,
                      child: _dashedLine(screenWidth * 0.9),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Highlights
              Center(
                child: Column(
                  children: [
                    Text(
                      isToday
                          ? "Today's Highlights"
                          : "Past Highlights",
                      style: TextStyle(
                        fontFamily: 'Delius',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF24524A),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: List.generate(3, (i) {
                        return GestureDetector(
                          onTap: isToday ? () => _openHighlightEditor(i) : null,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            margin: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 16),
                            decoration: BoxDecoration(
                              color: isToday ? Colors.white : const Color(0xFF24524A),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                  color: const Color(0xFF24524A), width: 1.5),
                            ),
                            child: Text(
                              highlightControllers[i].text.isEmpty
                                  ? "Write your good thing..."
                                  : highlightControllers[i].text,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.4,
                                color: highlightControllers[i].text.isEmpty
                                    ? Colors.grey
                                    : const Color(0xFF24524A),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: screenWidth * 0.9,
                      child: _dashedLine(screenWidth * 0.9),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Quote
              Center(
                child: Column(
                  children: [
                    Text(
                      isToday
                          ? "Quote of the Day"
                          : "Past Quote",
                      style: TextStyle(
                        fontFamily: 'Delius',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF24524A),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border:
                          Border.all(color: const Color(0xFF24524A), width: 1.5),
                        ),
                        child: Text(
                          '"$quote"',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF24524A),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              if (!isToday)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const HomeScreen()),
                      );
                    },
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF24524A)),
                    label: const Text(
                      "Back to Today",
                      style: TextStyle(
                        color: Color(0xFF24524A),
                        fontSize: 16,
                        fontWeight: FontWeight.w500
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
