import 'package:flutter/material.dart' hide Form;
import 'package:get/get.dart';
import 'package:task_9_meetup_ui/routes/app_router.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: StringResources.appTitle,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.initialRoute,
      getPages: AppRouter.routes,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(11, 115, 202, 1),
          primary: const Color.fromRGBO(11, 115, 202, 1),
        ),
        useMaterial3: true,
      ),
    );
  }
}


// TODO: feature: Implement the search functionality in InviteGuestListBottomSheet
// TODO: Implement the last 3 sub images in the form screen
// TODO: Refactor: Separate form field widgets into smaller widgets
// TODO: Refactor: Add all colors into a separate file