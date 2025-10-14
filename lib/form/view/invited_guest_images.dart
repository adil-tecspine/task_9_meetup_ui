import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/invite_guest_list_bottom_sheet.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class InvitedGuestImages extends StatelessWidget {
  const InvitedGuestImages({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(Dimens.s16),
            ),
          ),
          builder: (BuildContext context) => InviteGuestListBottomSheet(),
        );
      },
      child: Stack(
        children: List.generate(
          controller.selectedGuests.length > 5
              ? 6
              : controller.selectedGuests.length,
          (index) {
            return Positioned(
              left: index * 50.0,
              child: index == 5 && controller.selectedGuests.length > 5
                  ? CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.grey.shade300,
                      child: Text(
                        '+${controller.selectedGuests.length - 5}',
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
      ),
    );
  }
}
