import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/form/view/blue_add_icon_button.dart';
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
          suffixIcon: BlueAddIconButton(),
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
