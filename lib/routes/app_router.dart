import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/bindings/form_screen_binding.dart';
import 'package:task_9_meetup_ui/form/view/form_screen.dart';
import 'package:task_9_meetup_ui/routes/route_names.dart';

class AppRouter {
  AppRouter._();

  static const String initialRoute = RouteNames.formScreen;

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: RouteNames.formScreen,
      page: () => const FormScreen(),
      binding: FormScreenBinding(),
    ),
  ];
}
