import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class SubImagesRow extends StatelessWidget {
  const SubImagesRow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Obx(
      () => Row(
        spacing: Dimens.s8,
        children: [
          // First Container
          Expanded(
            child: GestureDetector(
              onTap: controller.selectedSubImages.isEmpty
                  ? () => controller.pickImages(ImageSource.gallery)
                  : null,
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      margin: EdgeInsets.all(Dimens.s8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: DesignTokens.borderRadius,
                        image: controller.selectedSubImages.isNotEmpty
                            ? DecorationImage(
                                image: FileImage(
                                  controller.selectedSubImages[0],
                                ),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: controller.selectedSubImages.isEmpty
                          ? Icon(Icons.add, size: Dimens.s40)
                          : null,
                    ),
                  ),
                  if (controller.selectedSubImages.isNotEmpty)
                    Positioned(
                      bottom: Dimens.s4,
                      right: Dimens.s4,
                      child: GestureDetector(
                        onTap: () => controller.removeImage(
                          controller.selectedSubImages[0],
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Second Container
          Expanded(
            child: GestureDetector(
              onTap: controller.selectedSubImages.length == 1
                  ? () => controller.pickImages(ImageSource.gallery)
                  : null,
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      margin: EdgeInsets.all(Dimens.s8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: DesignTokens.borderRadius,
                        image: controller.selectedSubImages.length >= 2
                            ? DecorationImage(
                                image: FileImage(
                                  controller.selectedSubImages[1],
                                ),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: controller.selectedSubImages.length == 1
                          ? Icon(Icons.add, size: Dimens.s40)
                          : null,
                    ),
                  ),
                  if (controller.selectedSubImages.length >= 2)
                    Positioned(
                      bottom: Dimens.s4,
                      right: Dimens.s4,
                      child: GestureDetector(
                        onTap: () => controller.removeImage(
                          controller.selectedSubImages[1],
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Third Container
          Expanded(
            child: GestureDetector(
              onTap: controller.selectedSubImages.length == 2
                  ? () => controller.pickImages(ImageSource.gallery)
                  : null,
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      margin: EdgeInsets.all(Dimens.s8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                        borderRadius: DesignTokens.borderRadius,
                        image: controller.selectedSubImages.length == 3
                            ? DecorationImage(
                                image: FileImage(
                                  controller.selectedSubImages[2],
                                ),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: controller.selectedSubImages.length == 2
                          ? Icon(Icons.add, size: Dimens.s40)
                          : null,
                    ),
                  ),
                  if (controller.selectedSubImages.length == 3)
                    Positioned(
                      bottom: Dimens.s4,
                      right: Dimens.s4,
                      child: GestureDetector(
                        onTap: () => controller.removeImage(
                          controller.selectedSubImages[2],
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
