import 'dart:math';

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
          builder: (BuildContext context) => const InviteGuestListBottomSheet(),
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalGuests = controller.selectedGuests.length;
          if (totalGuests == 0) {
            return const SizedBox.shrink();
          }

          const maxVisibleAvatars = 9;
          const overlapFactor = 0.6; // 40% overlap keeps circles readable
          final diameter =
              constraints.maxWidth /
              (1 + (maxVisibleAvatars - 1) * overlapFactor);
          final radius = diameter / 2;
          final step = min(diameter, diameter * overlapFactor);

          final displayActualGuests = min(totalGuests, maxVisibleAvatars - 1);
          final showOverflow = totalGuests > maxVisibleAvatars - 1;
          final totalCircles = showOverflow
              ? maxVisibleAvatars
              : min(totalGuests, maxVisibleAvatars);

          return SizedBox(
            width: constraints.maxWidth,
            height: diameter,
            child: Stack(
              children: List.generate(totalCircles, (index) {
                final left = index * step;

                if (showOverflow && index == totalCircles - 1) {
                  final remainingGuests = totalGuests - displayActualGuests;
                  return Positioned(
                    left: left,
                    child: CircleAvatar(
                      radius: radius,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: radius - 2,
                        backgroundColor: Colors.grey.shade300,
                        child: Text(
                          '+$remainingGuests',
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                final guestIndex = index;
                return Positioned(
                  left: left,
                  child: CircleAvatar(
                    radius: radius,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: radius - 2,
                      backgroundImage: NetworkImage(
                        controller.selectedGuests[guestIndex].profilePictureUrl,
                      ),
                    ),
                  ),
                );
              }),
            ),
          );
        },
      ),
    );
  }
}
