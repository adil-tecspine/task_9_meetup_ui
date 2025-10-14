import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/form/view/invite_guest_list_bottom_sheet.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class InviteGuestsField extends StatelessWidget {
  const InviteGuestsField({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetWithLabel(
      StringResources.inviteGuestsLabel,
      TextFormField(
        readOnly: true,
        decoration: InputDecoration(
          hintText: StringResources.inviteGuestsHint,
          suffixIcon: Container(
            margin: const EdgeInsets.all(Dimens.s12),
            decoration: BoxDecoration(
              // Color.fromRGBO(11, 115, 202, 1)
              gradient: const LinearGradient(
                colors: [
                  Color.fromRGBO(11, 115, 202, 1),
                  Color.fromRGBO(3, 169, 244, 1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.add, color: Colors.white, size: 20),
          ),
          border: OutlineInputBorder(borderRadius: DesignTokens.borderRadius),
        ),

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
      ),
    );
  }
}
