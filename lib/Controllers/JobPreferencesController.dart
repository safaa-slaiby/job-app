
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';
import '../Models/Jobs.dart';
import '../Models/Category.dart';
import 'package:dio/dio.dart';
import '../Routes/AppRoute.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JobPreferencesController extends GetxController {
  // TextControllers
  TextEditingController title = TextEditingController();
  TextEditingController salary_range = TextEditingController();
  TextEditingController description = TextEditingController();
  TextEditingController job_type = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController status = TextEditingController();
int? userId;
  RxBool isLoading = false.obs;
  List<Category> categories = [];
  Category? selectedCategory;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    loadUserId();
  }

  void loadUserId() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  userId = prefs.getInt('userId') ;
  //print("User ID loaded: $userId");
  update();
  }

  Future<void> fetchCategories() async {
    try {
      final response = await Dioclient().getinstance().get('/categories');
      final List data = response.data['data'];
      categories = data.map((item) => Category.fromJson(item)).toList().cast<Category>();
      update();
    } catch (e) {
      print("Error fetching categories: $e");
    }
  }

  void postJob() async {
    if(selectedCategory == null){
      Get.snackbar("Error", "please select a category");
      return;
    }
    try {
      isLoading.value = true;


      final job = Job(
        title: title.text,
        location: location.text,
        salary_range: salary_range.text ,
        description: description.text,
        status: status.text,
        is_premium: 1,
        user_id: userId,
        job_type: job_type.text,
        category: selectedCategory,
      );

      var response = await Dioclient().getinstance().post(
        '/jobs',
        data: job.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jobData = response.data['data'];
        final createdJobId = jobData['id'];
        final newJob = Job.fromJson(jobData);


        ShowSuccessDialog(
          Get.context!,
          "Success",
          "Job posted successfully!",
              () {

              },
        );
        Get.snackbar("Success", "Job posted successfully");

        Get.toNamed(AppRoute.previewjob, arguments: newJob);

      } else {
        ShowSuccessDialog(
          Get.context!,
          "Error",
          "Failed to post job",
              () {},
        );
      }
    } catch (e) {
      ShowSuccessDialog(
        Get.context!,
        "Exception",
        "Error: $e",
            () {},
      );
    } finally {
      isLoading.value = false;
    }
  }


  }











