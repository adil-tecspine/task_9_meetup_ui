import 'package:flutter/material.dart' hide Form;
import 'package:task_9_meetup_ui/form/view/form_screen.dart';
import 'package:task_9_meetup_ui/utils/string_resources.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: StringResources.appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FormScreen(),
    );
  }
}


// TODO: Refactor: Use GetxController for state management in form_screen.dart
// TODO: Refactor: Separate form field widgets into smaller widgets
// TODO: Refactor: Add all colors into a separate file