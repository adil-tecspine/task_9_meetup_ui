import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class TimePicker extends StatelessWidget {
  const TimePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Expanded(
      child: WidgetWithLabel(
        StringResources.planTimeLabel,
        Obx(
          () => TextFormField(
            readOnly: true,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: DesignTokens.borderRadius,
                borderSide: BorderSide(color: DesignTokens.borderColor),
              ),
              hintStyle: controller.selectedTime.value == null
                  ? DesignTokens.hintTextStyle
                  : TextStyle(fontSize: Dimens.s12, color: Colors.black),
              hintText: controller.selectedTime.value == null
                  ? StringResources.planTimeHint
                  :
                    // Format the DateTime using DateFormat
                    // String formattedTime = DateFormat('h:mm a').format(dateTime); // 12-hour format with AM/PM
                    DateFormat('h:mm a').format(
                      DateTime(
                        0,
                        0,
                        0,
                        controller.selectedTime.value!.hour,
                        controller.selectedTime.value!.minute,
                      ),
                    ),
              prefixIcon: Icon(Icons.access_time),
              border: OutlineInputBorder(
                borderRadius: DesignTokens.borderRadius,
              ),
            ),
            onTap: () async {
              TimeOfDay? pickedTime = await showTimePicker(
                context: context,
                initialTime: controller.selectedTime.value ?? TimeOfDay.now(),
              );
              if (pickedTime != null) {
                controller.selectedTime.value = pickedTime;
              }
            },
            validator: (value) {
              if (controller.selectedTime.value == null) {
                return StringResources.planTimeError;
              }
              return null;
            },
          ),
        ),
      ),
    );
  }
}
