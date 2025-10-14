import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class ImageSourceSelector extends StatelessWidget {
  const ImageSourceSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return SafeArea(
      child: Wrap(
        children: <Widget>[
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: Text(StringResources.cameraLabel),
            onTap: () {
              Navigator.of(context).pop();
              controller.pickImage(ImageSource.camera);
            },
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: Text(StringResources.galleryLabel),
            onTap: () {
              Navigator.of(context).pop();
              controller.pickImage(ImageSource.gallery);
            },
          ),
        ],
      ),
    );
  }
}
