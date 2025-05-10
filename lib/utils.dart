import 'package:ridedriver/app/model/transaction_model.dart';
import 'package:translator/translator.dart';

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

  Future<String> translateToBangla(String englishText) async {
    final translator = GoogleTranslator();
    final translation = await translator.translate(englishText, to: 'bn');
    return translation.text;
  }

  Future<Map<String, String>> translateTransaction(
      Map<String, dynamic> json) async {
    final translator = GoogleTranslator();

    try {
      String description = json['description'] ?? '';
      String paymentMethod = json['payment_method'] ?? '';
      double amount = double.tryParse(json['amount'].toString()) ?? 0.0;

      DateTime createdAt;
      try {
        createdAt = DateTime.parse(json['created_at']);
      } catch (e) {
        print('Date parse error: $e');
        createdAt = DateTime.now();
      }

      final translatedDescription =
          await translator.translate(description, to: 'bn');
      final translatedPaymentMethod =
          await translator.translate(paymentMethod, to: 'bn');

      final formattedDate = formatDateToBangla(createdAt);
      final formattedAmount =
          '${convertEnglishToBanglaNumber(amount.toStringAsFixed(2))}৳';

      return {
        'title': translatedDescription.text,
        'date': formattedDate,
        'amount': formattedAmount,
        'paymentMethod': translatedPaymentMethod.text,
      };
    } catch (e) {
      return {};
    }
  }

  String convertEnglishToBanglaNumber(String input) {
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const bangla = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];

    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(english[i], bangla[i]);
    }
    return input;
  }

  String formatDateToBangla(DateTime dateTime) {
    String formatted = "${dateTime.day}/${dateTime.month}/${dateTime.year}";
    return convertEnglishToBanglaNumber(formatted);
  }

  Future<List<Map<String, String>>> translateAllTransactions(
      List<Transaction> transactions) async {
    return await Future.wait(
        transactions.map((tx) => Utils().translateTransaction(tx.toJson())));
  }
}
