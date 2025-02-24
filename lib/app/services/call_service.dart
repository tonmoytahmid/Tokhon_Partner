import 'package:url_launcher/url_launcher.dart';

Future<void> callNumber(String number) async {
  final Uri url = Uri.parse('tel:$number');
  if (!await launchUrl(url)) {
    throw Exception('Could not launch $url');
  }
}
