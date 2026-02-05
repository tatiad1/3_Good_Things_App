import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../services/hive_service.dart';
import 'HomeScreen.dart';
import '../Pages/CalendarScreen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late final Box dailyBox;

  @override
  void initState() {
    super.initState();
    dailyBox = HiveService.dailyBox;
  }

  @override
  Widget build(BuildContext context) {
    final String username = dailyBox.get('username', defaultValue: 'User');
    final int themeColorValue = dailyBox.get('themeColor', defaultValue: 0xFF24524A);
    final Color themeColor = Color(themeColorValue);
    final String reminder = dailyBox.get('reminder', defaultValue: 'Not set');

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),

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
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const CalendarScreen()),
                );              },
            ),

          ],
        ),
      ),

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
              // optionally show profile options
            },
          ),
        ],
      ),


      body: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Divider(color: Color(0xFFB0C0BA), thickness: 1.2),
            const SizedBox(height: 16),
            // 🔹 Centered "My Account" title
            const Center(
              child: Text(
                'My Account',
                style: TextStyle(
                  fontFamily: 'Delius',
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF24524A),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 🔹 My Account Section: Avatar + Name/Theme
            Container(
              padding: const EdgeInsets.fromLTRB(35, 16, 0, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF24524A), width: 1.2),
              ),
              child: Row(
                children: [
                  // Avatar Circle
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: themeColor,
                    child: const Icon(Icons.account_circle, size: 40, color: Colors.white),
                  ),
                  const SizedBox(width: 25),

                  // Name and Theme
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Name: $username',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF24524A),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Text(
                            'Theme:  ',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF24524A),
                            ),
                          ),
                          Container(
                            width: 34,
                            height: 24,
                            decoration: BoxDecoration(
                              color: themeColor,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFF24524A), width: 1),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Divider
            const Divider(color: Color(0xFFB0C0BA), thickness: 1.2),
            const SizedBox(height: 16),

            // 🔹 Settings Section Title
            const Center(
              child: Text(
                'Settings',
                style: TextStyle(
                  fontFamily: 'Delius',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF24524A),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 🔹 Settings items (no containers)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  const Text(
                    'Reminder: ',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                  ),
                  Text(
                    reminder,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  const Text(
                    'Theme:  ',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF24524A),
                    ),
                  ),
                  Container(
                    width: 34,
                    height: 24,
                    decoration: BoxDecoration(
                      color: themeColor,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFF24524A), width: 1),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
