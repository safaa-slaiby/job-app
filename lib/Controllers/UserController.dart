import 'package:get/get.dart';

class UserController extends GetxController {
  var userType = ''.obs;

  void setUserType(String type) {
    userType.value = type;
  }
}
