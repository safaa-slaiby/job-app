import 'package:get/get.dart';

import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:jobmoduleapp/Controllers/JobHomeController.dart';

class JobListBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => JobHomeController());
  }

}