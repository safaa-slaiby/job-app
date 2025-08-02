import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';

import '../Models/User.dart';

class EducationController extends GetxController{
  TextEditingController email = TextEditingController();
  TextEditingController university = TextEditingController();
  TextEditingController location= TextEditingController();
  TextEditingController degree = TextEditingController();
  TextEditingController startdate = TextEditingController();
  TextEditingController enddate = TextEditingController();

  void Education() async{
    //print("name: ${name.text}");
    User user = User(
      email:email.text,
      university:university.text,
      location:location.text,
      degree: degree.text,

      startdate: startdate.text,
      enddate: enddate.text,
    );

    String requestBody= user.toJson();
    var post = await Dioclient().getinstance().post('/education', data:requestBody);

    if (post.statusCode ==200){
      ShowSuccessDialog(Get.context!, "success", "user registered successfully",(){});
      //Get.snackbar("success", "user registered successfully");

    }else {
      ShowSuccessDialog(Get.context!, "error", "user registered failed", (){});

    }

  }
}