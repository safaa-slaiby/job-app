import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';
import '../Core/Network/DioClient.dart';
import '../Models/User.dart';
import '../Routes/AppRoute.dart';
import 'package:dio/dio.dart' as dio;
import 'package:shared_preferences/shared_preferences.dart';

class PersonalController extends GetxController{
  final dio.Dio _dio = Dioclient().getinstance();

  TextEditingController email = TextEditingController();
  TextEditingController name= TextEditingController();
  //TextEditingController phonenumber = TextEditingController();
  //TextEditingController gender = TextEditingController();
  //TextEditingController dateofbirth = TextEditingController();
  TextEditingController bio = TextEditingController();
  TextEditingController companyname = TextEditingController();
  TextEditingController companywebsite = TextEditingController();
  TextEditingController resume = TextEditingController();
  TextEditingController location = TextEditingController();

  User? user;
  String? token;
  bool isLoading = false;
  bool hasUser = false;

  @override
  void onInit() {
    super.onInit();
    loadUserData();

  }


  Future<void> loadUserData() async {


    final prefs = await SharedPreferences.getInstance();

    hasUser = prefs.containsKey('user');
    if (!hasUser) {
      print("No user data found in SharedPreferences.");
      return;
    }
    print("User data found in SharedPreferences.");

    // Load token and user data from SharedPreferences




    token = prefs.getString('token');
    String? userJson = prefs.getString('user');

    if (token == null || userJson == null) {
      print("Token is null, cannot load user data.");
      return;
    }
    print("Token loaded: $token");
    // Load user data from SharedPreferences


    final userData = prefs.getString('user');
    if (userData == null) {
      print("User data is null, cannot load user.");
      return;
    }
    print("User data loaded from SharedPreferences: $userData");
    // Parse user data and update the user object
    // Ensure userData is not null before parsing


    if (userData != null) {
      user = User.fromJson(jsonDecode(userData));

      name.text = user?.name ?? '';
    //  location.text = user?.location ?? '';
     // bio.text = user?.bio ?? '';
      email.text = user?.email ?? '';
     // companyname.text = user?.companyname ?? '';
      //companywebsite.text = user?.companywebsite ?? '';
     // resume.text = user?.resume ?? '';
    }

    print("Loaded Token: $token");
    print("Loaded User ID: ${user?.id}");
    update();
  }


  Future<void> personalinformation(BuildContext context)

  async {
    if (token == null) {
      print("Token is null, cannot update profile.");
      return;
    }
    try {
      isLoading = true;
      update();

    //  print("Name: $name");
      //  print("Role: $role");
     // print("Location: $location");
    //  print("Bio: $bio");
      //
      Map<String, dynamic> data = {
        '_method': 'PUT',
        'name': name.text,
        'location': location.text,
        // 'role': role,
        'bio': bio.text,
        'email': email.text,
        'companyname': companyname.text,
        'companywebsite': companywebsite.text,
        //'resume': resume.text,

      };



      dio.FormData formData = dio.FormData.fromMap(data);

      final response = await _dio.post('user/${user!.id}',
        data: formData,);
      //print("response: ${response.data}");
      if (response.statusCode == 200) {
        // user = User.fromJson(response.data['data']);
        final updatedUser = response.data['data'] ?? response.data;
        user = User.fromJson(updatedUser);

        final prefs = await SharedPreferences.getInstance();
        prefs.setString('user', jsonEncode(user!.toMap()));
     name.text = user!.name ?? '';
        location.text = user!.location ?? '';
        // roleController.text = user!.role ?? '';
       bio.text = user!.bio ?? '';
      email.text = user!.email ?? '';
       companyname.text = user!.companyname ?? '';
       companywebsite.text = user!.companywebsite ?? '';
      //  resume.text = user!.resume ?? '';

        Get.snackbar('Success', 'Profile updated successfully');
        //final updatedUserMap = response.data['user'];
        Get.toNamed(AppRoute.skills, arguments: {
          'user': user!.id,
        });



      } else {
        Get.snackbar("false", "something went wrong");
      //  print("Name: $name");
        //  print("Role: $role");
       // print("Location: $location");
      //  print("Bio: $bio");
      }
    } catch (e) {
     // print("Update error: $e");
      Get.snackbar("false", "something went wrong");
    }

    isLoading = false;
    update();
  }






}