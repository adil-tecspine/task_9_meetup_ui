import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';
import 'package:task_9_meetup_ui/form/models/company_choice.dart';
import 'package:task_9_meetup_ui/form/view/widget_with_label.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

class DesiredCompanyFilterChips extends StatelessWidget {
  const DesiredCompanyFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormScreenController>();
    return WidgetWithLabel(
      StringResources.companyLabel,
      Obx(
        () => Wrap(
          spacing: Dimens.s8,
          children: controller.companyChoices.map((choice) {
            final isSelected = controller.selectedCompanies.contains(choice);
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
                    (CompanyChoice selectedChoice) => selectedChoice == choice,
                  );
                }
              },
              selectedColor: Colors.blue,
              backgroundColor: Colors.grey[200],

              checkmarkColor: Colors.white,
              labelStyle: TextStyle(color: Colors.black),
              avatar: Icon(choice.icon),
            );
          }).toList(),
        ),
      ),
    );
  }
}
