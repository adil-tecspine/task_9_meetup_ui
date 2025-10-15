import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';

class TextFieldWithLabel extends StatelessWidget {
  const TextFieldWithLabel({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.prefixIcon,
    this.maxLines,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Icon? prefixIcon;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return WidgetWithLabel(
      label,
      TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: DesignTokens.hintTextStyle,
          prefixIcon: prefixIcon,
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          enabledBorder: OutlineInputBorder(
            borderRadius: DesignTokens.borderRadius,
            borderSide: BorderSide(color: DesignTokens.borderColor),
          ),
          border: OutlineInputBorder(borderRadius: DesignTokens.borderRadius),
        ),

        validator: validator,
      ),
    );
  }
}
