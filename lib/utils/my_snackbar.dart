

import 'package:material_ui/material_ui.dart';

class MySnackbar {
  static void showSuccess(BuildContext context, String message){
    _show(
        context,
        message,
        const Color(0xFF11796F));
  }

  static void showError(BuildContext context, String message){
    _show(
        context,
        message,
        const Color(0xFFB3261E)
    );
  }

  static void _show(BuildContext context, String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14
            ),
          ),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const .all(16),
      ),
    );
  }
}