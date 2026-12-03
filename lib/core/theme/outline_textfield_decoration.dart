import 'package:material_ui/material_ui.dart';

InputDecoration outlineTextFieldDecoration({
  required String labelText,
  required String hintText,
  IconData? prefixIcon,
}) {
  return InputDecoration(
    labelText: labelText,
    hintText: hintText,
    prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  );
}
