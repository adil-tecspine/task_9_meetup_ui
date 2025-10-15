// ignore_for_file: unused_field

import 'dart:io';

import 'package:flutter/material.dart' hide Visibility;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/data/dummy_guests.dart';
import 'package:task_9_meetup_ui/form/models/company_choice.dart';
import 'package:task_9_meetup_ui/form/models/guest.dart';
import 'package:task_9_meetup_ui/form/models/visibility_enum.dart';

class FormScreenController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final plans = ['Concert', 'Conference', 'Meetup', 'Birthday', 'Other'];
  final companyChoices = [
    CompanyChoice('Male'),
    CompanyChoice('Female'),
    CompanyChoice('Other'),
  ];
  final List<Guest> dummyGuests = dummyGuestsMap
      .map((guestMap) => Guest.fromMap(guestMap))
      .toList();

  late final TextEditingController planNameController;
  late final TextEditingController locationController;
  late final TextEditingController descriptionController;
  late final TextEditingController searchBarController;

  final RxnString selectedPlan = RxnString();
  final Rxn<DateTime> selectedDate = Rxn<DateTime>();
  final Rxn<TimeOfDay> selectedTime = Rxn<TimeOfDay>();
  final Rx<Visibility> selectedVisibility = Visibility.public.obs;
  final RxList<CompanyChoice> selectedCompanies = <CompanyChoice>[].obs;
  final RxList<Guest> selectedGuests = <Guest>[].obs;
  final RxList<Guest> filteredGuests = <Guest>[].obs;
  final Rxn<File> heroImage = Rxn<File>();
  final RxList<File> selectedSubImages = <File>[].obs;

  @override
  void onInit() {
    super.onInit();
    initialize();
  }

  void initialize() {
    planNameController = TextEditingController();
    locationController = TextEditingController();
    descriptionController = TextEditingController();
    searchBarController = TextEditingController();
    filteredGuests.value = List<Guest>.from(dummyGuests);
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      heroImage.value = File(pickedFile.path);
    }
  }

  void toggleInviteGuest(Guest guest) {
    if (selectedGuests.contains(guest)) {
      selectedGuests.remove(guest);
    } else {
      selectedGuests.add(guest);
    }
  }

  void _addImage(File image) {
    selectedSubImages.add(image);
  }

  void removeImage(File image) {
    selectedSubImages.remove(image);
  }

  Future<void> pickImages(ImageSource source) async {
    final picker = ImagePicker();
    const maxImages = 3;

    if (maxImages - selectedSubImages.length == 1) {
      final pickedImage = await picker.pickImage(source: source);
      if (pickedImage != null) {
        _addImage(File(pickedImage.path));
      }
      return;
    }

    if (selectedSubImages.length < maxImages) {
      final pickedImages = await picker.pickMultiImage(
        limit: maxImages - selectedSubImages.length,
      );

      if (pickedImages.isNotEmpty) {
        for (var i = 0; i < 3; i++) {
          _addImage(File(pickedImages[i].path));
        }
        if (pickedImages.length > 3) {
          Get.snackbar(
            'Warning',
            'You Picked More Than 3 Images so only first 3 of them will be added',
          );
        }
      }
    }
  }

  void filterGuests(String query) {
    if (query.isEmpty) {
      filteredGuests.value = List<Guest>.from(dummyGuests);
    } else {
      filteredGuests.value = dummyGuests
          .where(
            (guest) => guest.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    }
  }
}
