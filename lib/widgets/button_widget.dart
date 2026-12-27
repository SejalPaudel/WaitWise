import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final  VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF11796F),
          foregroundColor: Colors.white,
          elevation: 0,

          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: .bold
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)
          ),
        ),
          onPressed: onPressed,
          child: Text(text)
      ),
    );
  }
}