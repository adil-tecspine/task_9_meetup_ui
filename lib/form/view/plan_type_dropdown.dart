import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class PlanTypeDropdown extends StatelessWidget {
  const PlanTypeDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(StringResources.planTypeLabel),
        Obx(
          () => DropdownButtonFormField<String>(
            initialValue: controller.selectedPlan.value,
            hint: Text(StringResources.planTypeHint),
            items: controller.plans.map((plan) {
              return DropdownMenuItem<String>(value: plan, child: Text(plan));
            }).toList(),
            onChanged: (newValue) => controller.selectedPlan.value = newValue,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(Dimens.s8),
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
      ],
    );
  }
}
