import 'package:flutter/material.dart' hide Visibility;
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/models/visibility_enum.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class VisibiltySelector extends StatelessWidget {
  const VisibiltySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Column(
      children: [
        Text(StringResources.visibilityLabel),
        SizedBox(
          width: double.infinity,
          child: Obx(
            () => SegmentedButton<Visibility>(
              segments: Visibility.values.map((visibility) {
                return ButtonSegment<Visibility>(
                  value: visibility,
                  label: Text(visibility.name),
                );
              }).toList(),
              selected: <Visibility>{controller.selectedVisibility.value},
              onSelectionChanged: (Set<Visibility> newSelection) =>
                  controller.selectedVisibility.value = newSelection.first,
              showSelectedIcon: false,
              style: SegmentedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimens.s8),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
