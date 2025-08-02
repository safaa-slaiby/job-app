import 'dart:convert';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'dart:io';
import '../Core/Network/DioClient.dart';
import '../Models/Skills.dart';
import '../Models/User.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/User.dart';
import 'package:image_picker/image_picker.dart';
class SettingController extends GetxController {
  // User info
  final dio.Dio _dio = Dioclient().getinstance();

  //final Dio _dio = Dio();
  final picker = ImagePicker();

  User? user;
  String? token;

  //  String? name;
  //  String? role;
  //  String? location;
  //  String? bio;
  //  String? profilePhoto;
  //  File? profileImage;
  String? localEducation;
  String? localExperience;
  bool isLoading = false;
  bool hasUser = false;
  File? imageFile;
  TextEditingController nameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController roleController = TextEditingController();
  TextEditingController bioController = TextEditingController();


  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void setUser(User newUser) {
    user = newUser;
    //initializeEditableFields();
    update();
  }

  void setToken(String newToken) {
    token = newToken;
  }




  Future<void> saveToLocal(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
    if (key == 'education') localEducation = value;
    if (key == 'experience') localExperience = value;
    update();
  }

  Future<void> loadLocalFields() async {
    final prefs = await SharedPreferences.getInstance();
    localEducation = prefs.getString('education');
    localExperience = prefs.getString('experience');
  }


  Future<void> loadUserData() async {
    try {
      isLoading = true;
      final prefs = await SharedPreferences.getInstance();

      String? userString = prefs.getString('user');
      token = prefs.getString('token');
    //  print('User String: $userString');
      if (userString == null) {
        print("No user data found in SharedPreferences");
      }


      if (userString != null) {
        Map<String, dynamic> userMap = jsonDecode(userString);
        user = User.fromJson(userMap);
        nameController.text = user!.name ?? '';
        locationController.text = user!.location ?? '';
      //  roleController.text = user!.role ?? '';
        bioController.text = user!.bio ?? '';

        print('User loaded: ${user?.name}');
        print('user id: ${user?.id}');
        //final userJson = jsonDecode(userString);
        //user = User.fromJson(userJson);

        hasUser = true;
        await loadLocalFields();
        update();
        // initializeEditableFields();
      } else {
        hasUser = false;
      }
    } catch (e) {
      print("Error loading user: $e");
      hasUser = false;
    }

    isLoading = false;
    update();
    if (hasUser) {
      await fetchUserFromApi();
    }
  }

  Future<void> fetchUserFromApi() async {
    try {
      isLoading = true;
      update();

      final response = await _dio.get('users/${user!.id}/skills');

      if (response.statusCode == 200) {
        //final userData = response.data;
final List<dynamic> skillsData = response.data;
        //if (userData['skills'] != null && user != null) {
       //   user!.skills =
          //    (userData['skills'] as List)
         //     .map((skill) => Skill.fromJson(skill))
          //    .toList();
user!.skills = skillsData.map((skillJson) => Skill.fromJson(skillJson)).toList();


          final prefs = await SharedPreferences.getInstance();
          prefs.setString('user', jsonEncode(user!.toMap()));
          hasUser = true;

      } else {
        hasUser = false;
      }
    } catch (e) {
      print('Error fetching user from API: $e');
      hasUser = false;
    }

    isLoading = false;
    update();
  }







  Future<void> updateProfile({ required String name,
 // required String role,
  required String location,
  required String bio,
}) async {
    if (token == null) {
      print("Token is null, cannot update profile.");
      return;
    }
    try {
    isLoading = true;
    update();

   // print("Name: $name");
  //  print("Role: $role");
   // print("Location: $location");
   // print("Bio: $bio");
    //
    Map<String, dynamic> data = {
      '_method': 'PUT',
      'name': name,
      'location': location,
     // 'role': role,
      'bio': bio,
    };

    if (imageFile != null) {
      data['profile_photo'] =
      await dio.MultipartFile.fromFile(imageFile!.path);
    }

    dio.FormData formData = dio.FormData.fromMap(data);

      final response = await _dio.post('user/${user!.id}',
        data: formData,);
    print("response: ${response.data}");
      if (response.statusCode == 200) {
       // user = User.fromJson(response.data['data']);
        final updatedUser = response.data['data'] ?? response.data;
        user = User.fromJson(updatedUser);

        final prefs = await SharedPreferences.getInstance();
        prefs.setString('user', jsonEncode(user!.toMap()));
        nameController.text = user!.name ?? '';
        locationController.text = user!.location ?? '';
       // roleController.text = user!.role ?? '';
        bioController.text = user!.bio ?? '';
        Get.snackbar('Success', 'Profile updated successfully');
        //final updatedUserMap = response.data['user'];


        //final prefs = await SharedPreferences.getInstance();

      } else {
        Get.snackbar("false", "something went wrong");
      }
    } catch (e) {
     // print("Update error: $e");
      Get.snackbar("false", "something went wrong");
    }

    isLoading = false;
    update();
  }

  void updateField(String field, String value) {
    if (user == null) return;

    String? currentValue;

    switch (field) {
      case 'name':
        currentValue = user!.name;
        break;
     // case 'role':
       // currentValue = user!.role;
       // break;
      case 'location':
        currentValue = user!.location;
        break;
      case 'bio':
        currentValue = user!.bio;
        break;
    }

    if (currentValue == value) {

      Get.snackbar("Info", "No changes detected in $field");
      return;
    }

    // Update UI text fields regardless
    switch (field) {
      case 'name':
        nameController.text = value;
        user!.name = value;
        break;
    //  case 'role':
    //    roleController.text = value;
    //    user!.role = value;
     //   break;
      case 'location':
        locationController.text = value;
        user!.location = value;

        break;
      case 'bio':
        bioController.text = value;
        user!.bio = value;
        break;
    }



    updateProfile(
      name: nameController.text,
    //  role: roleController.text,
      location: locationController.text,
      bio: bioController.text,
    );
  }












  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      imageFile = File(picked.path);
      update();
    }
  }



}





