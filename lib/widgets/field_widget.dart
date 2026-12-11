import 'package:material_ui/material_ui.dart';

class FieldWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.validator,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.onSuffixPressed,
  });

  final TextEditingController controller;
  final String labelText;
  final String? Function(String?)? validator;
  final bool isObscure;
  final TextInputType keyboardType;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixPressed;

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF11796F);
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        hintText: labelText,
        contentPadding: .symmetric(
          horizontal: 15,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.black
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: primaryGreen,
            width: 1.5
          ),
        ),
        //suffix icon
        suffixIcon: suffixIcon == null ? null : IconButton(
            onPressed: onSuffixPressed,
            icon: Icon(suffixIcon),
        ),
      ),

      validator: validator,
    );
  }
}