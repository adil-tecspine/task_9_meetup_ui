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

    return Container(
      color: Colors.white,
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7, // Start at 70% height
        minChildSize: 0.3,
        maxChildSize: 1.0,
        builder: (BuildContext context, ScrollController scrollController) {
          return Obx(
            () => Column(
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
                  padding: EdgeInsets.symmetric(
                    horizontal: Dimens.s16,
                    vertical: Dimens.s12,
                  ),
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
                  child: Material(
                    elevation: 2,
                    shadowColor: Colors.grey,
                    borderRadius: DesignTokens.borderRadius,
                    child: TextField(
                      controller: controller.searchBarController,
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: StringResources.guestListSearchHint,
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: DesignTokens.borderRadius,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: DesignTokens.borderRadius,
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: DesignTokens.borderRadius,
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                      ),
                      onChanged: (value) {
                        controller.filterGuests(value);
                      },
                    ),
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
                      controller: scrollController,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: ListView.separated(
                          controller: scrollController,
                          separatorBuilder: (context, index) => Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 12,
                            ),
                            child: Divider(height: Dimens.s1),
                          ),
                          itemCount: controller.filteredGuests.length,
                          itemBuilder: (context, index) {
                            final guest = controller.filteredGuests[index];
                            return Obx(
                              () => ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    guest.profilePictureUrl,
                                  ),
                                ),
                                title: Text(
                                  guest.name,
                                  style: TextStyle(
                                    fontSize: Dimens.s12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  guest.email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: Dimens.s12,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                trailing: ElevatedButton(
                                  onPressed: () =>
                                      controller.toggleInviteGuest(guest),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        controller.selectedGuests.contains(
                                          guest,
                                        )
                                        ? Colors.grey
                                        : Color.fromRGBO(11, 115, 202, 1),
                                    foregroundColor: Colors.white,
                                    minimumSize: Size(40, 25),
                                  ),
                                  child: FittedBox(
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
