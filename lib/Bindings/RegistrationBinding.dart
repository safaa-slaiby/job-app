import 'package:get/get.dart';

import '../Controllers/RegistrationController.dart';

class RegistrationBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
   final userRole = Get.arguments ?? 'jobseeker';
    Get.lazyPut(() => RegistrationController(userRole: userRole));
  }

}