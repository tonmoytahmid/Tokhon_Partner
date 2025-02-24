import 'package:intl/intl.dart';

String formatDateTime(String rideTime) {
  DateTime parsedDate = DateTime.parse(rideTime); // Parse the input ISO date

  DateTime now = DateTime.now();
  String dayLabel;

  if (parsedDate.day == now.day) {
    dayLabel = "Today";
  } else if (parsedDate.day == now.add(const Duration(days: 1)).day) {
    dayLabel = "Tomorrow";
  } else {
    dayLabel =
        DateFormat('EEE').format(parsedDate); // Day of the week (e.g., Monday)
  }

  String timeLabel = DateFormat('h:mm a')
      .format(parsedDate); // Time in 12-hour format (e.g., 4:30 PM)

  return "$dayLabel $timeLabel"; // e.g., "Today 4:30 PM" or "Monday 4:30 PM"
}
