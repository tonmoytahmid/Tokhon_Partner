import 'package:flutter/material.dart';

customalertDialog(
    BuildContext context, String title, String message, Function onYes) {
  return AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: <Widget>[
      TextButton(
        onPressed: () {
          onYes();
          Navigator.of(context).pop();
        },
        child: const Text('OK'),
      ),
      TextButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: const Text('No'),
      ),
    ],
  );
}
