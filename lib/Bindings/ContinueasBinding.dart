import 'package:get/get.dart';

import '../Controllers/ContinueasController.dart';

class ContinueasBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => ContinueasController());
  }

}