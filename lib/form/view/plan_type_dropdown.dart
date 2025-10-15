import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class PlanTypeDropdown extends StatelessWidget {
  const PlanTypeDropdown({super.key});

  final double iconAngle = 90 * 3.1415926535897932 / 180;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return WidgetWithLabel(
      StringResources.planTypeLabel,
      Obx(
        () => DropdownButtonFormField<String>(
          initialValue: controller.selectedPlan.value,
          borderRadius: DesignTokens.borderRadius,
          dropdownColor: Colors.white,
          icon: Transform.rotate(
            angle: iconAngle,
            child: const Icon(Icons.chevron_right_rounded),
          ),
          hint: Text(
            StringResources.planTypeHint,
            style: DesignTokens.hintTextStyle,
          ),

          items: controller.plans.map((plan) {
            return DropdownMenuItem<String>(value: plan, child: Text(plan));
          }).toList(),
          onChanged: (newValue) => controller.selectedPlan.value = newValue,
          decoration: InputDecoration(
            hintStyle: DesignTokens.hintTextStyle,
            border: OutlineInputBorder(borderRadius: DesignTokens.borderRadius),
            enabledBorder: OutlineInputBorder(
              borderRadius: DesignTokens.borderRadius,
              borderSide: BorderSide(color: DesignTokens.borderColor),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return StringResources.planTypeError;
            }
            return null;
          },
        ),
      ),
    );
  }
}
