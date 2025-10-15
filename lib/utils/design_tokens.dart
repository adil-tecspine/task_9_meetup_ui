import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class DesignTokens {
  DesignTokens._();

  static TextStyle hintTextStyle = TextStyle(
    color: Colors.grey.shade400,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
  );

  static const BorderRadius borderRadius = BorderRadius.all(
    Radius.circular(Dimens.s12),
  );

  static Color borderColor = Colors.grey.shade400;
}
