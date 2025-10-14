import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class WidgetWithLabel extends StatelessWidget {
  const WidgetWithLabel(this.label, this.child, {super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Dimens.s12,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        child,
      ],
    );
  }
}
