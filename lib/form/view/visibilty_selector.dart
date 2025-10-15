import 'package:flutter/cupertino.dart' hide Visibility;
import 'package:flutter/material.dart' hide Visibility;
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/models/visibility_enum.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/formatter.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class VisibiltySelector extends StatelessWidget {
  const VisibiltySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return WidgetWithLabel(
      StringResources.visibilityLabel,
      SizedBox(
        width: double.infinity,
        child: Obx(
          () => Container(
            decoration: BoxDecoration(
              borderRadius: DesignTokens.borderRadius,
              border: Border.all(color: DesignTokens.borderColor),
            ),
            child: CupertinoSlidingSegmentedControl(
              backgroundColor: Colors.white,
              thumbColor: const Color.fromRGBO(11, 115, 202, 1),
              padding: const EdgeInsets.all(0),
              groupValue: controller.selectedVisibility.value,
              children: Map.fromEntries(
                Visibility.values.map(
                  (visibility) => MapEntry(
                    visibility,
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: Dimens.s12,
                        horizontal: Dimens.s16,
                      ),
                      child: Text(
                        visibility.name.capitalize(),
                        style: TextStyle(
                          color:
                              controller.selectedVisibility.value == visibility
                              ? CupertinoColors
                                    .white // Selected color
                              : CupertinoColors.black, // Unselected color
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              onValueChanged: (Visibility? newValue) {
                if (newValue != null) {
                  controller.selectedVisibility.value = newValue;
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}


// SegmentedButton<Visibility>(
//             segments: Visibility.values.map((visibility) {
//               return ButtonSegment<Visibility>(
//                 value: visibility,
//                 label: Text(visibility.name.capitalize()),
//               );
//             }).toList(),
//             selected: <Visibility>{controller.selectedVisibility.value},
//             onSelectionChanged: (Set<Visibility> newSelection) =>
//                 controller.selectedVisibility.value = newSelection.first,
//             showSelectedIcon: false,
//             style: SegmentedButton.styleFrom(
//               padding: EdgeInsets.symmetric(vertical: Dimens.s12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: DesignTokens.borderRadius,
//               ),
//               backgroundColor: Colors.white,
//               foregroundColor: Colors.black,
//               selectedBackgroundColor: Theme.of(context).primaryColor,
//               selectedForegroundColor: Colors.white,
//             ),
//           )