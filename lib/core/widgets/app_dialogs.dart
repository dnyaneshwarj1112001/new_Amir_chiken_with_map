import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppDialogs {
  static Future<void> showErrorDilog(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onConfirm,
  }) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false, // Prevents closing when tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Text(
              message,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop(); // Closes the dialog
              },
            ),
            ElevatedButton(
              child: const Text('Confirm'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
