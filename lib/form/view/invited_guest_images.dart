import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';

class InvitedGuestImages extends StatelessWidget {
  const InvitedGuestImages({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return Stack(
      children: List.generate(
        controller.selectedGuests.length > 8
            ? 9
            : controller.selectedGuests.length,
        (index) {
          return Positioned(
            left: index * 50.0,
            child: index == 8 && controller.selectedGuests.length > 8
                ? CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey.shade300,
                    child: Text(
                      '+${controller.selectedGuests.length - 8}',
                      style: TextStyle(color: Colors.black, fontSize: 16.0),
                    ),
                  )
                : CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 32,
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(
                        controller.selectedGuests[index].profilePictureUrl,
                      ),
                      radius: 30.0, // Adjust radius as needed
                    ),
                  ),
          );
        },
      ),
    );
  }
}
