import 'package:get/get.dart';

import '../Controllers/PreviewJobController.dart';

class PreviewJobBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => PreviewJobController());
  }

}