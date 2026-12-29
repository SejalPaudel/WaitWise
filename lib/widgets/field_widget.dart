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
    this.prefixIcon,
  });

  final TextEditingController controller;
  final String labelText;
  final String? Function(String?)? validator;
  final bool isObscure;
  final TextInputType keyboardType;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixPressed;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    final primaryGreen = Theme.of(context).colorScheme.primary;
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,

      decoration: InputDecoration(
        hintText: labelText,
        contentPadding: .symmetric(horizontal: 15, vertical: 17),
        //border
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.black),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryGreen, width: 1.5),
        ),
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        //suffix icon
        suffixIcon: suffixIcon == null
            ? null
            : IconButton(onPressed: onSuffixPressed, icon: Icon(suffixIcon)),
      ),

      validator: validator,
    );
  }
}
