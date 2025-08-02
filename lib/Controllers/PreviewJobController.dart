import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';

import '../Models/User.dart';
import '../Models/Jobs.dart';
import 'package:shared_preferences/shared_preferences.dart';
class PreviewJobController extends GetxController{
  Job? job;

  @override
  void onInit() {
    super.onInit();

    final jobData = Get.arguments;
    if (jobData is Job) {
      job = jobData;
    }


}}






















