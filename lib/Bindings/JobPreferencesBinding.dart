
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:jobmoduleapp/Controllers/JobPreferencesController.dart';

class JobPreferencesBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => JobPreferencesController());
  }

}