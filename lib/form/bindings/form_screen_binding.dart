import 'package:get/get.dart';
import 'package:task_9_meetup_ui/form/controller/form_screen_controller.dart';

class FormScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FormScreenController());
  }
}
