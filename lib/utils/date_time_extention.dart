import 'package:intl/intl.dart';

extension ArticleTimeExtension on DateTime? {
  String get articleTime {
    if (this == null) {
      return "Not Available";
    }

    final DateTime date = this!;
    final DateTime now = DateTime.now();
    final Duration diff = now.difference(date);

    if (diff.isNegative) {
      return _formatDate(date);
    }

    if (diff.inSeconds < 60) {
      return "${diff.inSeconds} seconds ago";
    }

    if (diff.inMinutes < 60) {
      final int seconds = diff.inSeconds % 60;
      return "${diff.inMinutes} minutes $seconds seconds ago";
    }

    if (diff.inHours < 24) {
      final int minutes = diff.inMinutes % 60;
      return "${diff.inHours} hours $minutes minutes ago";
    }

    if (diff.inDays < 7) {
      final timeStr = DateFormat('h:mm a').format(date);

      final yesterday = now.subtract(const Duration(days: 1));
      final isStrictlyYesterday =
          date.day == yesterday.day &&
          date.month == yesterday.month &&
          date.year == yesterday.year;

      if (isStrictlyYesterday) {
        return "Yesterday at $timeStr";
      }

      final String dayName = DateFormat('EEEE').format(date);
      return "$dayName at $timeStr";
    }

    return _formatDate(date);
  }

  String _formatDate(DateTime date) {
    final String day = date.day.toString();
    final String month = DateFormat('MMM').format(date);
    final String year = date.year.toString();
    return "$day${_getOrdinal(date.day)} $month, $year";
  }

  String _getOrdinal(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }
}
