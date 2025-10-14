import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/image_source_selector.dart';
import 'package:task_9_meetup_ui/form/view/white_close_icon_button.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class MainImagePicker extends StatelessWidget {
  const MainImagePicker({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return WidgetWithLabel(
      StringResources.addImageLabel,
      Obx(
        () => GestureDetector(
          onTap: controller.heroImage.value == null
              ? () {
                  showModalBottomSheet(
                    context: context,
                    builder: (BuildContext context) {
                      return ImageSourceSelector();
                    },
                  );
                }
              : null,
          child: Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 1),
              borderRadius: DesignTokens.borderRadius,
              image: controller.heroImage.value != null
                  ? DecorationImage(
                      image: FileImage(controller.heroImage.value!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: controller.heroImage.value == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo, size: 40),
                      SizedBox(height: Dimens.s8),
                      Text(
                        StringResources.addImageHint,
                        style: TextStyle(
                          fontSize: Dimens.s16,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: Dimens.s4),
                      Text(
                        StringResources.addImageSize,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  )
                : Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => controller.heroImage.value = null,
                      child: const WhiteCloseIconButton(),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
