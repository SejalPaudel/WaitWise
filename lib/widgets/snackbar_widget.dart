import 'package:material_ui/material_ui.dart';

class SnackbarWidget extends StatelessWidget {
  const SnackbarWidget({
    super.key,
    required this.message,
    this.backgroundColor = const Color(0xFF173B46),
    this.duration = const Duration(seconds: 3),
  });

  final String message;
  final Color backgroundColor;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      backgroundColor: backgroundColor,
      duration: duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const .all(16),
    );
  }

  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBarWidget(
        message: message,
        backgroundColor: const Color(0xFF11796F),
      ),
    );
  }

  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBarWidget(
        message: message,
        backgroundColor: const Color(0xFFB3261E),
      ),
    );
  }
}



