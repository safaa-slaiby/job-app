import 'package:get/get.dart';

import '../Controllers/PostJobController.dart';

class JobpostBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => PostJobController());
  }

}