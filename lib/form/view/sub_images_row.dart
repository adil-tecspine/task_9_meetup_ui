import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/blue_add_icon_button.dart';
import 'package:task_9_meetup_ui/form/view/white_close_icon_button.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class SubImagesRow extends StatelessWidget {
  const SubImagesRow({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Obx(() {
      final images = controller.selectedSubImages;
      final imageCount = images.length;

      // Add tile always sits immediately after the last image, moving left to right.
      final int? addSlotIndex = imageCount < 3 ? imageCount : null;

      return Row(
        spacing: Dimens.s8,
        children: List.generate(3, (index) {
          if (index < imageCount) {
            return Expanded(
              child: _ImageTile(
                image: images[index],
                onRemove: () => controller.removeImage(images[index]),
              ),
            );
          }

          if (addSlotIndex == index && imageCount < 3) {
            return Expanded(
              child: _AddTile(
                onTap: () => controller.pickImages(ImageSource.gallery),
              ),
            );
          }

          return const Expanded(child: SizedBox.shrink());
        }),
      );
    });
  }
}

class _AddTile extends StatelessWidget {
  const _AddTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          margin: EdgeInsets.all(Dimens.s8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 1),
            borderRadius: DesignTokens.borderRadius,
          ),
          child: BlueAddIconButton(needSmallerSize: true),
        ),
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  const _ImageTile({required this.image, required this.onRemove});

  final File image;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            margin: EdgeInsets.all(Dimens.s8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 1),
              borderRadius: DesignTokens.borderRadius,
              image: DecorationImage(
                image: FileImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: Dimens.s4,
          right: Dimens.s4,
          child: GestureDetector(
            onTap: onRemove,
            child: const WhiteCloseIconButton(),
          ),
        ),
      ],
    );
  }
}
