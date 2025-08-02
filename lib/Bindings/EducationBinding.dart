import 'package:get/get.dart';

import '../Controllers/EducationController.dart';

class EducationBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => EducationController());
  }

}