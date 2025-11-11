class Exam {
  String id;
  String subject;
  DateTime dateTime;
  List<String> rooms;

  Exam({
    required this.id,
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate {
    return '${dateTime.day}.${dateTime.month}.${dateTime.year}';
  }

  String get formattedTime {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String getTimeRemaining() {
    final now = DateTime.now();
    if (isPast) {
      return 'Завршен';
    }

    final difference = dateTime.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }
}