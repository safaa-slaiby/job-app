import 'package:get/get.dart';

import '../Controllers/SkillsController.dart';

class SkillsBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SkillsController());
  }

}