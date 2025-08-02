// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../Core/Network/DioClient.dart';
//
// import 'package:get/get.dart';
// import '../models/Jobs.dart'; // Assuming your model is in this path
//
// class JobSearchController extends GetxController {
//   final recommendedJobs = <Job>[].obs; // Use RxList for reactive updates
//   final searchController = TextEditingController();
//   final locationController = TextEditingController();
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Simulate fetching recommended jobs when the controller is initialized
//     fetchRecommendedJobs();
//   }
//
//   Future<void> fetchRecommendedJobs() async {
//     // In a real app, you'd fetch this data from an API
//     await Future.delayed(const Duration(seconds: 1)); // Simulate loading
//     recommendedJobs.value = [
//       Job(
//         title: "Senior Product Designer",
//         company: "Twitter",
//         location: "Pune",
//      //   employmentType: "Part Time",
//        // workMode: "Hybrid",
//     //    logoUrl: "assets/twitter_logo.png", // Replace with actual URL/asset
//       ),
//       Job(
//         title: "Senior Product Designer",
//         company: "Twitter",
//         location: "Pune",
//       //  employmentType: "Part Time",
//      //   workMode: "Hybrid",
//     //    logoUrl: "assets/twitter_logo.png", // Replace with actual URL/asset
//       ),
//       Job(
//         title: "Senior Product Designer",
//         company: "Twitter",
//         location: "Pune",
//       //  employmentType: "Part Time",
//       //  workMode: "Hybrid",
//       //  logoUrl: "assets/twitter_logo.png", // Replace with actual URL/asset
//       ),
//       // Add more job data
//     ];
//   }
//
//   void findJob() {
//     final searchQuery = searchController.text;
//     final locationQuery = locationController.text;
//     print("Searching for: $searchQuery in $locationQuery");
//     // Implement your job search logic here, likely updating another RxList
//   }
//
//   void viewAllRecommended() {
//     print("View all recommended jobs");
//     // Navigate to a screen showing all recommended jobs
//     // Get.to(() => AllRecommendedJobsScreen());
//   }
// }
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import '../Core/Network/DioClient.dart';
 import 'package:get/get.dart';
import '../Models/Jobs.dart';
import '../Core/Network/DioClient.dart';
import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';
import '../Core/Network/DioClient.dart';
class JobSearchController extends GetxController {

  TextEditingController keywordController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  List<Job> allJobs = [];
  List<Job> filteredJobs = [];

  Future<void> fetchJobs() async {
    try {
      final response = await Dioclient().getinstance().get('/jobs');
     // print("Status code: ${response.statusCode}");
     // print("Raw Response: ${response.data}");

      if (response.statusCode == 200 && response.data['data'] != null) {
        List jobsData = response.data['data'];
        allJobs = jobsData.map((job) => Job.fromJson(job)).toList();
        filteredJobs = List.from(allJobs);
        update();
      }
    } catch (e) {
      print('Error fetching jobs: $e');
    }
  }

  void findJobs() {
    String query = keywordController.text.toLowerCase();
    String locationQuery = locationController.text.toLowerCase();

    filteredJobs = allJobs.where((job) {
      final titleMatch = job.title.toLowerCase().contains(query);
      final jobTypeMatch = (job.job_type ?? '').toLowerCase().contains(query);
      final locationMatch = job.location.toLowerCase().contains(locationQuery);

      return (titleMatch || jobTypeMatch) &&
          (locationQuery.isEmpty || locationMatch);
    }).toList();
    update();
  }
}





























//}
