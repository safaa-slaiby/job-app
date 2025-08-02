
import 'package:get/get.dart';

import '../Controllers/JobSearchController.dart';

class JobSearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JobSearchController());
  }
}