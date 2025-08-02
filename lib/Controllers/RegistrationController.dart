import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Core/Network/DioClient.dart';
import 'package:jobmoduleapp/Core/Network/ShowSuccessDialog.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../Models/User.dart';
import '../Routes/AppRoute.dart';

class RegistrationController extends GetxController{
 Dio dio = Dio();
 final String userRole;

 RegistrationController({required this.userRole});
  final  email = TextEditingController();
  final  name= TextEditingController();
 // TextEditingController phone = TextEditingController();
  final password = TextEditingController();




  void register(BuildContext context) async {
   //print(" Starting registration: ");
     // print("Name: ${name.text}");
     //print("Email: ${email.text}");
    //  print("Password: ${password.text}");
   //print("Role: $userRole");
   if (name.text.isEmpty || email.text.isEmpty || password.text.isEmpty) {
    //  print("Missing fields");
     ShowSuccessDialog(context, "Error", "Please fill all required fields", () {});
          return;
      }

   try {
       User user = User(
            name: name.text,
            email:email.text,
           // phone: phone.text,
         password: password.text,
           role: userRole,
         profile_photo:'none',
     bio:'none',
     companyname:'none',
       companywebsite:'none',
     resume:'none',
        location:'none',
        );

      String requestBody= user.toJson();



     var post = await Dioclient().getinstance().post('register', data:user.toMap());
      // print(" Full Response: ${post.data}");

       //print("STATUS: ${post.statusCode}");
     //   print("RESPONSE: ${post.data}");
   //   print("name: ${name.text}");
    //  print("email: ${email.text}");
     //  print("password: ${password.text}");
     //  print("userRole: job seeker");

       final responseBody = post.data is String ? jsonDecode(post.data) : post.data;
       //print("Response Body: ${responseBody['success']}");
     //  print("Type of success: ${responseBody['success'].runtimeType}");
       final prefs = await SharedPreferences.getInstance();
        //await prefs.clear();
    await prefs.remove('token');
      await prefs.remove('user');

       await prefs.setString('token', responseBody['token']);
      await prefs.setString('user', jsonEncode(responseBody['user']));
       final userData = responseBody['user'];
       if (userData != null && userData['id'] != null) {
         await prefs.setInt('userId', userData['id']);
       }
       if (post.statusCode == 200 && (responseBody['success'] == true || responseBody['success'] == 'true')) {
         final prefs = await SharedPreferences.getInstance();
         await prefs.remove('token');
         await prefs.remove('user');          //prefs.setString('token', responseBody['token']);


         final token = responseBody['token'];
         final user = responseBody['user'];// await prefs.clear(); // ✨ يمسح أي داتا قديمة


         if (token != null && user != null) {
           await prefs.setString('token', token);
           await prefs.setString('user', jsonEncode(user));
          // print("Saved token: $token");
           //print(" Saved user: ${user['email']} / ID: ${user['id']}");
         } else {
           print("Token or user missing from response");
         }

         ShowSuccessDialog(context, "", responseBody['message'] ?? "User registered successfully", () {
          // if (userRole == "Company") {
           //  Get.toNamed(AppRoute.postjob);
         //  }else
        //   {Get.toNamed(AppRoute.personalinformation);}
         });
         Get.snackbar("Success", responseBody['message'] ?? "User registered successfully");
       } else {
         ShowSuccessDialog(context, "", responseBody['message'] ?? "User registration failed", () {
          if (userRole == "Company") {
            Get.toNamed(AppRoute.jobpreferences);
          }else
          {

            Get.toNamed(AppRoute.personalinformation);


          }
         });


       }
      }  catch (e) {
         print(" Catch Error: $e");

         if (e is DioException) {
           final errorData = e.response?.data;
           print("Response data: ${e.response?.data}");

           if (e.response?.statusCode == 422 && errorData != null) {
             String errorMsg = errorData['message'] ?? "Validation failed";
             ShowSuccessDialog(context, "Error", errorMsg, () {});
             return;
           }

         }
        ShowSuccessDialog(context, "Failed", "User  Already Registered", () {

         });

       }
      }




  }



