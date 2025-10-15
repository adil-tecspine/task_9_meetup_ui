import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class DatePicker extends StatelessWidget {
  const DatePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Expanded(
      child: WidgetWithLabel(
        StringResources.planDateLabel,
        Obx(
          () => TextFormField(
            readOnly: true,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: DesignTokens.borderRadius,
                borderSide: BorderSide(color: DesignTokens.borderColor),
              ),
              hintStyle: controller.selectedDate.value == null
                  ? DesignTokens.hintTextStyle
                  : TextStyle(fontSize: Dimens.s12, color: Colors.black),
              hintText: controller.selectedDate.value == null
                  ? StringResources.planDateHint
                  : '${controller.selectedDate.value!.day}/${controller.selectedDate.value!.month}/${controller.selectedDate.value!.year}',
              prefixIcon: Icon(Icons.calendar_today),
              border: OutlineInputBorder(
                borderRadius: DesignTokens.borderRadius,
              ),
            ),
            onTap: () async {
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: controller.selectedDate.value ?? DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2101),
              );
              if (pickedDate != null) {
                controller.selectedDate.value = pickedDate;
              }
            },
            validator: (value) {
              if (controller.selectedDate.value == null) {
                return StringResources.planDateError;
              }
              return null;
            },
          ),
        ),
      ),
    );
  }
}
