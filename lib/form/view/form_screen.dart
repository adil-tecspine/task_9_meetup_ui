import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/data/dummy_guests.dart';
import 'package:task_9_meetup_ui/form/models/company_choice.dart';
import 'package:task_9_meetup_ui/form/models/guest.dart';
import 'package:task_9_meetup_ui/form/view/invite_guest_list_bottom_sheet.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/formatter.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

// TODO: Use custom_sliding_segmented_control package to create custom segemented button
// TODO: Also need to implement min and max date for date picker
// TODO: Also need to implement min and max character limits for text fields

enum Visibility { public, private }

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _plans = ['Concert', 'Conference', 'Meetup', 'Birthday', 'Other'];
  final _companyChoices = [
    CompanyChoice('Male'),
    CompanyChoice('Female'),
    CompanyChoice('Other'),
  ];
  final List<Guest> dummyGuests = dummyGuestsMap
      .map((guestMap) => Guest.fromMap(guestMap))
      .toList();

  late final TextEditingController _planNameController;
  late final TextEditingController _locationController;
  late final TextEditingController _descriptionController;

  String? _selectedPlan;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  Visibility _selectedVisibility = Visibility.public;
  final List<CompanyChoice> _selectedCompanies = [];
  final List<Guest> _selectedGuests = [];
  File? _heroImage;

  @override
  void initState() {
    super.initState();
    _planNameController = TextEditingController();
    _locationController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  void toggleInviteGuest(Guest guest) {
    setState(() {
      if (_selectedGuests.contains(guest)) {
        _selectedGuests.remove(guest);
      } else {
        _selectedGuests.add(guest);
      }
    });
  }

  void buildGuestBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Dimens.s16)),
      ),
      builder: (BuildContext context) => InviteGuestListBottomSheet(
        dummyGuests,
        _selectedGuests,
        toggleInviteGuest,
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _heroImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(StringResources.createPlan, textAlign: TextAlign.center),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Plan Name
                    Text(StringResources.planNameLabel),
                    TextFormField(
                      controller: _planNameController,
                      decoration: InputDecoration(
                        hintText: StringResources.planNameHint,
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Dimens.s8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringResources.planNameError;
                        }
                        return null;
                      },
                    ),

                    // Plan Type Dropdown
                    Text(StringResources.planTypeLabel),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedPlan,
                      hint: Text(StringResources.planTypeHint),
                      items: _plans.map((plan) {
                        return DropdownMenuItem<String>(
                          value: plan,
                          child: Text(plan),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedPlan = newValue;
                        });
                      },
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Dimens.s8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringResources.planTypeError;
                        }
                        return null;
                      },
                    ),

                    // Date And Time Pickers
                    Row(
                      children: [
                        // Date Picker
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Date'),
                              TextFormField(
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: _selectedDate == null
                                      ? StringResources.planDateHint
                                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                                  prefixIcon: Icon(Icons.calendar_today),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      Dimens.s8,
                                    ),
                                  ),
                                ),
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate:
                                        _selectedDate ?? DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2101),
                                  );
                                  if (pickedDate != null) {
                                    setState(() {
                                      _selectedDate = pickedDate;
                                    });
                                  }
                                },
                                validator: (value) {
                                  if (_selectedDate == null) {
                                    return StringResources.planDateError;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),

                        // Time Picker
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text('Time'),
                              TextFormField(
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: _selectedTime == null
                                      ? StringResources.planTimeHint
                                      : '${_selectedTime!.hour}:${_selectedTime!.minute} ${_selectedTime!.hour < 12 ? 'AM' : 'PM'}',
                                  prefixIcon: Icon(Icons.access_time),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      Dimens.s8,
                                    ),
                                  ),
                                ),
                                onTap: () async {
                                  TimeOfDay? pickedTime = await showTimePicker(
                                    context: context,
                                    initialTime:
                                        _selectedTime ?? TimeOfDay.now(),
                                  );
                                  if (pickedTime != null) {
                                    setState(() {
                                      _selectedTime = pickedTime;
                                    });
                                  }
                                },
                                validator: (value) {
                                  if (_selectedTime == null) {
                                    return StringResources.planTimeError;
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Location Text Field
                    Text(StringResources.locationLabel),
                    TextFormField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        hintText: StringResources.locationHint,
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        prefixIcon: Icon(Icons.location_on),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Dimens.s8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringResources.locationError;
                        }
                        return null;
                      },
                    ),

                    // Visibility Selection using Segmented Button
                    Text(StringResources.visibilityLabel),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<Visibility>(
                        segments: <ButtonSegment<Visibility>>[
                          ButtonSegment<Visibility>(
                            value: Visibility.public,
                            label: Text(Visibility.public.name.capitalize()),
                          ),
                          ButtonSegment<Visibility>(
                            value: Visibility.private,
                            label: Text(Visibility.private.name.capitalize()),
                          ),
                        ],
                        selected: <Visibility>{_selectedVisibility},
                        onSelectionChanged: (Set<Visibility> newSelection) {
                          setState(() {
                            _selectedVisibility = newSelection.first;
                          });
                        },
                        showSelectedIcon: false,
                        style: SegmentedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimens.s8),
                          ),
                        ),
                      ),
                    ),

                    // Description Text Field
                    Text(StringResources.descriptionLabel),
                    TextFormField(
                      controller: _descriptionController,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: StringResources.descriptionHint,
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Dimens.s8),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringResources.descriptionError;
                        }
                        return null;
                      },
                    ),

                    // Desired Company FilterChips
                    Text(StringResources.companyLabel),
                    Wrap(
                      spacing: Dimens.s8,
                      children: _companyChoices.map((choice) {
                        final isSelected = _selectedCompanies.contains(choice);
                        return FilterChip(
                          label: Text(choice.name),
                          showCheckmark: false,
                          selected: isSelected,
                          shape: const StadiumBorder(),
                          onSelected: (bool selected) {
                            setState(() {
                              if (selected) {
                                _selectedCompanies.add(choice);
                              } else {
                                _selectedCompanies.removeWhere(
                                  (CompanyChoice selectedChoice) =>
                                      selectedChoice == choice,
                                );
                              }
                            });
                          },
                          selectedColor: Colors.blue,
                          checkmarkColor: Colors.white,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                          avatar: Icon(choice.icon),
                        );
                      }).toList(),
                    ),

                    // Invite Guests Text Field
                    Text(StringResources.inviteGuestsLabel),
                    TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: StringResources.inviteGuestsHint,
                        suffixIcon: Icon(Icons.add),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(Dimens.s8),
                        ),
                      ),

                      onTap: buildGuestBottomSheet,
                    ),
                    if (_selectedGuests.isNotEmpty)
                      SizedBox(
                        height: Dimens.s72,
                        child: Stack(
                          children: List.generate(
                            _selectedGuests.length > 8
                                ? 9
                                : _selectedGuests.length,
                            (index) {
                              return Positioned(
                                left: index * 50.0,
                                child: index == 8 && _selectedGuests.length > 8
                                    ? CircleAvatar(
                                        radius: 30,
                                        backgroundColor: Colors.grey.shade300,
                                        child: Text(
                                          '+${_selectedGuests.length - 8}',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      )
                                    : CircleAvatar(
                                        backgroundColor: Colors.white,
                                        radius: 32,
                                        child: CircleAvatar(
                                          backgroundImage: NetworkImage(
                                            _selectedGuests[index]
                                                .profilePictureUrl,
                                          ),
                                          radius:
                                              30.0, // Adjust radius as needed
                                        ),
                                      ),
                              );
                            },
                          ),
                        ),
                      ),

                    Text(StringResources.addImageLabel),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return SafeArea(
                              child: Wrap(
                                children: <Widget>[
                                  ListTile(
                                    leading: Icon(Icons.camera_alt),
                                    title: Text(StringResources.cameraLabel),
                                    onTap: () {
                                      Navigator.of(context).pop();
                                      _pickImage(ImageSource.camera);
                                    },
                                  ),
                                  ListTile(
                                    leading: Icon(Icons.photo_library),
                                    title: Text(StringResources.galleryLabel),
                                    onTap: () {
                                      Navigator.of(context).pop();
                                      _pickImage(ImageSource.gallery);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey, width: 1),
                          borderRadius: BorderRadius.circular(Dimens.s8),
                          image: _heroImage != null
                              ? DecorationImage(
                                  image: FileImage(_heroImage!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: _heroImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 40),
                                  SizedBox(height: Dimens.s8),
                                  Text(StringResources.addImageHint),
                                  SizedBox(height: Dimens.s4),
                                  Text(
                                    StringResources.addImageSize,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              )
                            : Align(
                                alignment: Alignment.topRight,
                                child: IconButton(
                                  icon: Icon(Icons.close, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      _heroImage = null;
                                    });
                                  },
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
