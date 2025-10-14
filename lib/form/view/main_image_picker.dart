import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/image_source_selector.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class MainImagePicker extends StatelessWidget {
  const MainImagePicker({super.key, required this.controller});

  final FormScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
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
            borderRadius: BorderRadius.circular(Dimens.s8),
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
                    Text(StringResources.addImageHint),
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
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.close, color: Colors.white, size: 20),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
