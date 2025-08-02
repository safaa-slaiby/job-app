import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';

import '../Models/User.dart';

class LocationController extends GetxController{
  TextEditingController email = TextEditingController();
  TextEditingController country = TextEditingController();
  TextEditingController street= TextEditingController();
  TextEditingController city = TextEditingController();

  void location() async{
    //print("name: ${name.text}");
    User user = User(
      email:email.text,
      country: country.text,
      street:street.text,
      city: city.text,

    );

    String requestBody= user.toJson();
    var post = await Dioclient().getinstance().post('/location', data:requestBody);

    if (post.statusCode ==200){
      ShowSuccessDialog(Get.context!, "success", "user registered successfully",(){});
      //Get.snackbar("success", "user registered successfully");

    }else {
      ShowSuccessDialog(Get.context!, "error", "user registered failed", (){});

    }

  }
}