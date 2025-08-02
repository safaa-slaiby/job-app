import 'package:get/get.dart';

import '../Controllers/PersonalContoller.dart';

class PersonalBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => PersonalController());
  }

}