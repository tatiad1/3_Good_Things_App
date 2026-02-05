import 'dart:math';

String dayKey(DateTime date) {
  return date.toIso8601String().split('T').first;
}

bool isSameDayOnly(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

const List<String> dailyQuotes = [
  "Believe you can and you're halfway there.",
  "Every day is a fresh start.",
  "Small steps still move you forward.",
  "You are doing better than you think.",
  "Progress, not perfection.",
];

String randomQuote() {
  return dailyQuotes[Random().nextInt(dailyQuotes.length)];
}
