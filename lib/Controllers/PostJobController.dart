import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';
import 'package:jobmoduleapp/Views/Job_preferences.dart';

import '../Models/User.dart';

class PostJobController extends GetxController{
  TextEditingController jobcategory = TextEditingController();
  TextEditingController salary = TextEditingController();
  TextEditingController minsalary= TextEditingController();
  TextEditingController maxsalary = TextEditingController();

  void JobPost() async{



  }
}