import 'package:hive/hive.dart';

class HiveService {
  static const String dailyBoxName = 'daily_entries';

  static Future<void> openDailyBox() async {
    await Hive.openBox(dailyBoxName);
  }

  static Box get dailyBox => Hive.box(dailyBoxName);
}
