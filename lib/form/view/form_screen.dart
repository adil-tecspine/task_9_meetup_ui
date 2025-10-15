import 'package:flutter/material.dart' hide Visibility;
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/view/date_picker.dart';
import 'package:task_9_meetup_ui/form/view/desired_company_filter_chips.dart';
import 'package:task_9_meetup_ui/form/view/invite_guests_field.dart';
import 'package:task_9_meetup_ui/form/view/invited_guest_images.dart';
import 'package:task_9_meetup_ui/form/view/main_image_picker.dart';
import 'package:task_9_meetup_ui/form/view/plan_type_dropdown.dart';
import 'package:task_9_meetup_ui/form/view/sub_images_row.dart';
import 'package:task_9_meetup_ui/form/view/text_field_with_label.dart';
import 'package:task_9_meetup_ui/form/view/time_picker.dart';
import 'package:task_9_meetup_ui/form/view/visibilty_selector.dart';
import 'package:task_9_meetup_ui/utils/design_tokens.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FormScreenController());
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                StringResources.createPlan,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Padding(
                padding: const EdgeInsets.all(Dimens.s16),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: Dimens.s12,
                    children: [
                      // Plan Name
                      TextFieldWithLabel(
                        label: StringResources.planNameLabel,
                        hint: StringResources.planNameHint,
                        controller: controller.planNameController,
                        maxLines: 1,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return StringResources.planNameError;
                          }
                          return null;
                        },
                      ),

                      // Plan Type Dropdown
                      PlanTypeDropdown(),

                      // Date And Time Pickers
                      Row(spacing: 20, children: [DatePicker(), TimePicker()]),

                      // Location Text Field
                      TextFieldWithLabel(
                        label: StringResources.locationLabel,
                        hint: StringResources.locationHint,
                        controller: controller.locationController,
                        prefixIcon: Icon(Icons.location_on_outlined),
                        maxLines: 1,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return StringResources.locationError;
                          }
                          return null;
                        },
                      ),

                      // Visibility Selection using Segmented Button
                      VisibiltySelector(),

                      // Description Text Field
                      TextFieldWithLabel(
                        label: StringResources.descriptionLabel,
                        hint: StringResources.descriptionHint,
                        controller: controller.descriptionController,
                        maxLines: 5,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return StringResources.descriptionError;
                          }
                          return null;
                        },
                      ),

                      // Desired Company FilterChips
                      DesiredCompanyFilterChips(),

                      // Invite Guests Text Field
                      InviteGuestsField(),

                      Obx(
                        () => controller.selectedGuests.isNotEmpty
                            ? SizedBox(
                                height: Dimens.s72,
                                child: InvitedGuestImages(),
                              )
                            : SizedBox.shrink(),
                      ),

                      // Main Image Picker
                      MainImagePicker(),

                      // Sub Images Picker
                      SubImagesRow(),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: Dimens.s16),
                            backgroundColor: Color.fromRGBO(11, 115, 202, 1),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: DesignTokens.borderRadius,
                            ),
                          ),
                          child: Text('Create Meetup'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
