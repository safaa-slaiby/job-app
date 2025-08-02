

import 'dart:convert';
import 'dart:math';
import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Core/Network/DioClient.dart';
import '../Core/Network/ShowSuccessDialog.dart';
import '../Models/User.dart';
import '../Routes/AppRoute.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Controllers/JobPreferencesController.dart';

import 'SettingController.dart';

class LoginController extends GetxController{

  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();
 late SharedPreferences prefs;
 @override
 void onInit() {
   super.onInit();
    _loadPrefs();
  }

       void _loadPrefs() async {
     prefs = await SharedPreferences.getInstance();

 if(prefs.getString('token') != null){
  }
  }



  void login(BuildContext context) async {
    try {
      User user = User(
        email: email.text,
        password: password.text,
      );

      String requestBody = user.toJson();
      var post = await Dioclient().getinstance().post(
          'login', data: requestBody);

      if (post.statusCode == 200) {
        if (post.data['success'] == true) {

          String token = post.data['token'];
          Map<String, dynamic> userMap = post.data['user'];

          await prefs.setString('token', token);

          await prefs.setString('user', jsonEncode(userMap));
          ShowSuccessDialog(
              context, "Success", "User login successfully", () {

//print(post.data['token']);
        prefs.setInt('user_id', post.data['user']['id']);
     // print(post.data['user']);
        // print("Response Body: ${post.data['token']}");
         Get.delete<JobPreferencesController>();
final jobPrefController = Get.put(JobPreferencesController());
jobPrefController.userId = post.data['user']['id'];
            Get.offAllNamed('/jobhome');

          });
        } else {
          ShowSuccessDialog(
              context, "Error", "Login failed", () {});
        }
      }
    } catch (e) {
      print(" Catch Error: $e");

      String errorMessage = 'Something went wrong';
      if (e is DioException) {
        errorMessage =
             'Login failed ';
      }

      ShowSuccessDialog(context, "Error", errorMessage, () {});
    }
  }}



