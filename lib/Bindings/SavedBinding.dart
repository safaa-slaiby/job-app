import 'package:get/get.dart';

import '../Controllers/SavedController.dart';

class SavedBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => SavedController());
  }

}