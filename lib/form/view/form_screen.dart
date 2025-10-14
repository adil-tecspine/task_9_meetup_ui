import 'dart:io';

import 'package:flutter/material.dart' hide Visibility;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/models/company_choice.dart';
import 'package:task_9_meetup_ui/form/models/visibility_enum.dart';
import 'package:task_9_meetup_ui/form/view/image_source_selector.dart';
import 'package:task_9_meetup_ui/form/view/invite_guest_list_bottom_sheet.dart';
import 'package:task_9_meetup_ui/form/view/invited_guest_images.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final List<File> _selectedImages = [];

  void _addImage(File image) {
    setState(() {
      _selectedImages.add(image);
    });
  }

  void removeImage(File image) {
    setState(() {
      _selectedImages.remove(image);
    });
  }

  Future<void> pickImages(ImageSource source) async {
    final picker = ImagePicker();
    const maxImages = 3;

    if (maxImages - _selectedImages.length == 1) {
      final pickedImage = await picker.pickImage(source: source);
      if (pickedImage != null) {
        _addImage(File(pickedImage.path));
      }
      return;
    }

    if (_selectedImages.length < maxImages) {
      final pickedImages = await picker.pickMultiImage(
        limit: maxImages - _selectedImages.length,
      );

      if (pickedImages.isNotEmpty) {
        for (var image in pickedImages) {
          _addImage(File(image.path));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FormScreenController());
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(StringResources.createPlan, textAlign: TextAlign.center),
              Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Plan Name
                    Text(StringResources.planNameLabel),
                    TextFormField(
                      controller: controller.planNameController,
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
                    Obx(
                      () => DropdownButtonFormField<String>(
                        initialValue: controller.selectedPlan.value,
                        hint: Text(StringResources.planTypeHint),
                        items: controller.plans.map((plan) {
                          return DropdownMenuItem<String>(
                            value: plan,
                            child: Text(plan),
                          );
                        }).toList(),
                        onChanged: (newValue) =>
                            controller.selectedPlan.value = newValue,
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
                    ),

                    // Date And Time Pickers
                    Row(
                      children: [
                        // Date Picker
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(StringResources.planDateLabel),
                              Obx(
                                () => TextFormField(
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    hintText:
                                        controller.selectedDate.value == null
                                        ? StringResources.planDateHint
                                        : '${controller.selectedDate.value!.day}/${controller.selectedDate.value!.month}/${controller.selectedDate.value!.year}',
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
                                          controller.selectedDate.value ??
                                          DateTime.now(),
                                      firstDate: DateTime(2000),
                                      lastDate: DateTime(2101),
                                    );
                                    if (pickedDate != null) {
                                      controller.selectedDate.value =
                                          pickedDate;
                                    }
                                  },
                                  validator: (value) {
                                    if (controller.selectedDate.value == null) {
                                      return StringResources.planDateError;
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Time Picker
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(StringResources.planTimeLabel),
                              Obx(
                                () => TextFormField(
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    hintText:
                                        controller.selectedTime.value == null
                                        ? StringResources.planTimeHint
                                        : '${controller.selectedTime.value!.hour}:${controller.selectedTime.value!.minute} ${controller.selectedTime.value!.hour < 12 ? 'AM' : 'PM'}',
                                    prefixIcon: Icon(Icons.access_time),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        Dimens.s8,
                                      ),
                                    ),
                                  ),
                                  onTap: () async {
                                    TimeOfDay? pickedTime =
                                        await showTimePicker(
                                          context: context,
                                          initialTime:
                                              controller.selectedTime.value ??
                                              TimeOfDay.now(),
                                        );
                                    if (pickedTime != null) {
                                      controller.selectedTime.value =
                                          pickedTime;
                                    }
                                  },
                                  validator: (value) {
                                    if (controller.selectedTime.value == null) {
                                      return StringResources.planTimeError;
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Location Text Field
                    Text(StringResources.locationLabel),
                    TextFormField(
                      controller: controller.locationController,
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
                      child: Obx(
                        () => SegmentedButton<Visibility>(
                          segments: Visibility.values.map((visibility) {
                            return ButtonSegment<Visibility>(
                              value: visibility,
                              label: Text(visibility.name),
                            );
                          }).toList(),
                          selected: <Visibility>{
                            controller.selectedVisibility.value,
                          },
                          onSelectionChanged: (Set<Visibility> newSelection) =>
                              controller.selectedVisibility.value =
                                  newSelection.first,
                          showSelectedIcon: false,
                          style: SegmentedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(Dimens.s8),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Description Text Field
                    Text(StringResources.descriptionLabel),
                    TextFormField(
                      controller: controller.descriptionController,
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
                    Obx(
                      () => Wrap(
                        spacing: Dimens.s8,
                        children: controller.companyChoices.map((choice) {
                          final isSelected = controller.selectedCompanies
                              .contains(choice);
                          return FilterChip(
                            label: Text(choice.name),
                            showCheckmark: false,
                            selected: isSelected,
                            shape: const StadiumBorder(),
                            onSelected: (bool selected) {
                              if (selected) {
                                controller.selectedCompanies.add(choice);
                              } else {
                                controller.selectedCompanies.removeWhere(
                                  (CompanyChoice selectedChoice) =>
                                      selectedChoice == choice,
                                );
                              }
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
                          builder: (BuildContext context) =>
                              InviteGuestListBottomSheet(),
                        );
                      },
                    ),

                    Obx(
                      () => controller.selectedGuests.isNotEmpty
                          ? SizedBox(
                              height: Dimens.s72,
                              child: InvitedGuestImages(),
                            )
                          : SizedBox.shrink(),
                    ),

                    Text(StringResources.addImageLabel),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return ImageSourceSelector();
                          },
                        );
                      },
                      child: Obx(
                        () => Container(
                          width: double.infinity,
                          height: 200,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey, width: 1),
                            borderRadius: BorderRadius.circular(Dimens.s8),
                            image: controller.heroImage.value != null
                                ? DecorationImage(
                                    image: FileImage(
                                      controller.heroImage.value!,
                                    ),
                                    fit: BoxFit.cover,
                                  )
                                : null,
                          ),
                          child: controller.heroImage.value == null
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
                                  child: GestureDetector(
                                    onTap: () =>
                                        controller.heroImage.value = null,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ),

                    // Sub Images Picker
                    Row(
                      spacing: Dimens.s8,
                      children: [
                        // First Container
                        Expanded(
                          child: GestureDetector(
                            onTap: _selectedImages.isEmpty
                                ? () => pickImages(ImageSource.gallery)
                                : null,
                            child: Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: Container(
                                    margin: EdgeInsets.all(Dimens.s8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Dimens.s8,
                                      ),
                                      image: _selectedImages.isNotEmpty
                                          ? DecorationImage(
                                              image: FileImage(
                                                _selectedImages[0],
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                    child: _selectedImages.isEmpty
                                        ? Icon(Icons.add, size: Dimens.s40)
                                        : null,
                                  ),
                                ),
                                if (_selectedImages.isNotEmpty)
                                  Positioned(
                                    bottom: Dimens.s4,
                                    right: Dimens.s4,
                                    child: GestureDetector(
                                      onTap: () =>
                                          removeImage(_selectedImages[0]),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black54,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),

                        // Second Container
                        Expanded(
                          child: GestureDetector(
                            onTap: _selectedImages.length == 1
                                ? () => pickImages(ImageSource.gallery)
                                : null,
                            child: Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: Container(
                                    margin: EdgeInsets.all(Dimens.s8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Dimens.s8,
                                      ),
                                      image: _selectedImages.length >= 2
                                          ? DecorationImage(
                                              image: FileImage(
                                                _selectedImages[1],
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                    child: _selectedImages.length == 1
                                        ? Icon(Icons.add, size: Dimens.s40)
                                        : null,
                                  ),
                                ),
                                if (_selectedImages.length >= 2)
                                  Positioned(
                                    bottom: Dimens.s4,
                                    right: Dimens.s4,
                                    child: GestureDetector(
                                      onTap: () =>
                                          removeImage(_selectedImages[1]),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black54,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),

                        // Third Container
                        Expanded(
                          child: GestureDetector(
                            onTap: _selectedImages.length == 2
                                ? () => pickImages(ImageSource.gallery)
                                : null,
                            child: Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: Container(
                                    margin: EdgeInsets.all(Dimens.s8),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Dimens.s8,
                                      ),
                                      image: _selectedImages.length == 3
                                          ? DecorationImage(
                                              image: FileImage(
                                                _selectedImages[2],
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                    child: _selectedImages.length == 2
                                        ? Icon(Icons.add, size: Dimens.s40)
                                        : null,
                                  ),
                                ),
                                if (_selectedImages.length == 3)
                                  Positioned(
                                    bottom: Dimens.s4,
                                    right: Dimens.s4,
                                    child: GestureDetector(
                                      onTap: () =>
                                          removeImage(_selectedImages[2]),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.black54,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
