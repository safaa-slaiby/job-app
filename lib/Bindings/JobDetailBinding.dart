import 'package:get/get.dart';

import '../Controllers/JobDetailsController.dart';

class JobDetailBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => JobDetailsController());
  }

}