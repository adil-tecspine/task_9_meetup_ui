import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/form/models/guest.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class InviteGuestListBottomSheet extends StatefulWidget {
  const InviteGuestListBottomSheet(
    this.dummyGuests,
    this._selectedGuests,
    this.onToggleInvite, {
    super.key,
  });
  final List<Guest> dummyGuests;
  final List<Guest> _selectedGuests;
  final void Function(Guest guest) onToggleInvite;

  @override
  State<InviteGuestListBottomSheet> createState() =>
      _InviteGuestListBottomSheetState();
}

class _InviteGuestListBottomSheetState
    extends State<InviteGuestListBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      builder: (BuildContext context, ScrollController scrollController) {
        return Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.symmetric(vertical: Dimens.s8),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(Dimens.s8),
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
              child: ListView.builder(
                controller: scrollController,
                itemCount: widget.dummyGuests.length,
                itemBuilder: (context, index) {
                  final guest = widget.dummyGuests[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(guest.profilePictureUrl),
                    ),
                    title: Text(guest.name),
                    subtitle: Text(guest.email),
                    trailing: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          widget.onToggleInvite(guest);
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget._selectedGuests.contains(guest)
                            ? Colors.grey
                            : Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        widget._selectedGuests.contains(guest)
                            ? 'Cancel Invite'
                            : 'Invite',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
