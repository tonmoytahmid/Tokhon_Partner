class Utils {
  String formatDateTime(DateTime date) {
    date = date.toLocal(); // 👈 Convert UTC to local time

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];

    String hour = (date.hour % 12 == 0 ? 12 : date.hour % 12).toString();
    String minute = date.minute.toString().padLeft(2, '0');
    String period = date.hour >= 12 ? 'PM' : 'AM';

    return "${date.day} ${months[date.month - 1]} ${date.year}, $hour:$minute $period";
  }
  // String formatDateTime(DateTime date) {
  //   const months = [
  //     'January',
  //     'February',
  //     'March',
  //     'April',
  //     'May',
  //     'June',
  //     'July',
  //     'August',
  //     'September',
  //     'October',
  //     'November',
  //     'December'
  //   ];

  //   String hour = (date.hour % 12 == 0 ? 12 : date.hour % 12).toString();
  //   String minute = date.minute.toString().padLeft(2, '0');
  //   String period = date.hour >= 12 ? 'PM' : 'AM';

  //   return "${date.day} ${months[date.month - 1]} ${date.year}, $hour:$minute $period";
  // }
}
