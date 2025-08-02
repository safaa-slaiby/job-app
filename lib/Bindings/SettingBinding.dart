import 'package:get/get.dart';

import '../Controllers/SettingController.dart';

class SettingBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SettingController());
  }

}