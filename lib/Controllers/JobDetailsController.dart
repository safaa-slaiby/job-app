import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart' as get_formdata;
import 'package:get/get_connect/http/src/multipart/multipart_file.dart' as get_multipartfile;
import 'package:dio/dio.dart' as dio;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';

class JobDetailsController extends GetxController {
  Future<void> submitApplication({
    required int jobId,
    required int userId,
    required String coverLetter,
    required File resumeFile,
  }) async {
    try {
      final formData = dio.FormData.fromMap({
        'job_id': jobId.toString(),
        'user_id': userId.toString(),
        'cover_letter': coverLetter,
        'status': 'applied',
        'resume': await dio.MultipartFile.fromFile(
          resumeFile.path,
          filename: resumeFile.path.split('/').last,
        ),
      });

      final response = await Dioclient().getinstance().post(
        'applications',
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Application submitted successfully");
      } else {
        Get.snackbar("Failed", "Something went wrong");
      }
    } catch (e) {
      Get.snackbar("Error", "Submission failed: $e");
    }
  }
}