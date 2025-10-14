import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class InviteGuestListBottomSheet extends StatelessWidget {
  const InviteGuestListBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();

    return DraggableScrollableSheet(
      expand: false,
      builder: (BuildContext context, ScrollController scrollController) {
        return Column(
          children: [
            Container(
              width: Dimens.s40,
              height: Dimens.s4,
              margin: EdgeInsets.symmetric(vertical: Dimens.s8),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: DesignTokens.borderRadius,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimens.s16),
              child: Text(
                StringResources.guestListLabel,
                style: TextStyle(
                  fontSize: Dimens.s20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Dimens.s16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: StringResources.guestListSearchHint,
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(Dimens.s8),
                  ),
                ),
                onChanged: (value) {
                  // Implement search functionality
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: Dimens.s8,
                  left: Dimens.s12,
                  right: Dimens.s16,
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Scrollbar(
                  thumbVisibility: true,
                  trackVisibility: true,
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: controller.dummyGuests.length,
                    itemBuilder: (context, index) {
                      final guest = controller.dummyGuests[index];
                      return Obx(
                        () => ListTile(
                          leading: CircleAvatar(
                            backgroundImage: NetworkImage(
                              guest.profilePictureUrl,
                            ),
                          ),
                          title: Text(guest.name),
                          subtitle: FittedBox(child: Text(guest.email)),
                          trailing: ElevatedButton(
                            onPressed: () =>
                                controller.toggleInviteGuest(guest),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  controller.selectedGuests.contains(guest)
                                  ? Colors.grey
                                  : Color.fromRGBO(11, 115, 202, 1),
                              foregroundColor: Colors.white,
                            ),
                            child: SizedBox(
                              width: Dimens.s60,
                              child: Text(
                                controller.selectedGuests.contains(guest)
                                    ? 'Cancel'
                                    : 'Invite',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: Dimens.s12),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
