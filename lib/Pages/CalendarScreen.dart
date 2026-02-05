import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../Pages/HomeScreen.dart';
import '../Pages/AccountScreen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),

      // 🔹 Hamburger Drawer
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              height: 80,
              width: double.infinity,
              color: const Color(0xFFB0C0BA),
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/GetStarted.png',
                width: 50,
                height: 50,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Color(0xFF24524A)),
              title: const Text('Home'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Color(0xFF24524A)),
              title: const Text('Calendar'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),

      // 🔹 AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8F7),
        elevation: 0,
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 28, color: Color(0xFF24524A)),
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
          child: Image.asset(
            'assets/images/GetStarted.png',
            width: 50,
            height: 50,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, size: 28, color: Color(0xFF24524A)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AccountScreen()),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Your Calendar',
              style: TextStyle(
                fontFamily: 'Delius',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color(0xFF24524A),
              ),
            ),
            const SizedBox(height: 12),
            const Divider(color: Color(0xFFB0C0BA), thickness: 1),
            const SizedBox(height: 12),

            // 🔹 Calendar
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF24524A), width: 1.2),
              ),
              child: TableCalendar(
                rowHeight: 70,
                daysOfWeekHeight: 40,
                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                ),
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                focusedDay: _focusedDay,
                firstDay: DateTime.utc(2023, 1, 1),
                lastDay: DateTime.now(),
                availableGestures: AvailableGestures.horizontalSwipe,

                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: const Color(0xFF24524A),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: const Color(0xFF24524A),
                    shape: BoxShape.circle,
                  ),
                  todayTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  selectedTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                onDaySelected: (selectedDay, focusedDay) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(selectedDate: selectedDay),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
