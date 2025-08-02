
import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';
import '../Core/Network/DioClient.dart';
import '../Routes/AppRoute.dart';
import '../Models/Jobs.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';

class JobHomeController extends GetxController {
  Dio dio = Dio();
  List<Job> job = [];


  bool isLoading = true;
  late SharedPreferences prefs;

  @override
  void onInit() {
    _loadPrefs();
    debugPrint("SkillsController Initialized");
    fetchJobs();
  }

  void _loadPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  int selectedIndex = 0;




  Future<void> fetchJobs() async {
    try {
      print("Fetching jobs from API...");
      final response = await Dioclient().getinstance().get('/jobs');
     // print("Raw Response: ${response.data}");
      //print("Status code: ${response.statusCode}");
      if (response.statusCode == 200){
        final jobModel = JobModel.fromJson(response.data);
        job = jobModel.data;
       // print("Skills loaded: ${job.length}");

       // print("Fetched Jobs Count: ${job.length}");
        update();
      } else {
        print('API Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Fetch jobs error: $e');
    }finally {
      isLoading = false;
      update();
    }
  }










  void onBottomNavTap(int index) {
    selectedIndex = index;
    update();
  }

  void goToJobDetails(Job job) {
    print("Navigating to job: ${job.title}");
  }

  void viewAllFollowed() {
    Get.toNamed('/joblist', arguments: job);
  }
  void viewAllRecentlyAdded() {
    Get.toNamed('/joblist', arguments: job);
  }
  void viewAllRecommended() {
    Get.toNamed('/joblist', arguments: job);

  }






  List<Job> savedJobs = [];

  void toggleSave(Job job) {
    job.isSaved = !job.isSaved;
    if (job.isSaved) {
      savedJobs.add(job);
    } else {
      savedJobs.removeWhere((j) => j.title == job.title);
    }
    update();
  }






  void logout() {
    prefs.remove('token');
    // Navigate to the login screen
    Get.offAllNamed(AppRoute.login);
  }

}













