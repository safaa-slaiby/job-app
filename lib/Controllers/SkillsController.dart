import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../Routes/AppRoute.dart';

import '../Core/Network/DioClient.dart';
import '../Models/Skills.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/User.dart';

class SkillsController extends GetxController {
  Dio dio = Dio();
  User? user;
  String? token;
  List<Skill> skills = [];
  List<int> selectedSkills = [];
  bool isLoading = true;



  late SharedPreferences prefs;
  @override
  void onInit() {
    super.onInit();
    _loadPrefs();
    debugPrint("SkillsController Initialized");
    fetchSkills();
  }

  void _loadPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }




  void fetchSkills() async {

    try {
      final response = await Dioclient().getinstance().get('/skill');
      if (response.statusCode == 200) {
        final skillsModel = SkillsModel.fromJson(response.data);
        skills = skillsModel.data;

      } else {
        print("Failed to fetch skills. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading = false;
      update();
    }
  }








  void toggleSkill(int skillId) {
    //final isAlreadySelected = selectedSkills.any((s) => s.id == skillId.id);

    if (selectedSkills.contains(skillId)) {
      selectedSkills.remove(skillId);
    } else {
      selectedSkills.add(skillId);
    }

    update();
  }

  void clearSelectedSkills() {
    selectedSkills.clear();
    update();
  }

  Future<void> saveSkillsForUser(
      int userId, String token
      ) async {
    if (selectedSkills.isEmpty) {
      Get.snackbar("Error", "Please select at least one skill");
      return;
    }

    try {
      final response = await Dioclient().getinstance().post(
        '/users/$userId/skills',
        data: jsonEncode({"skill_id": selectedSkills}),
      );

      if (response.statusCode == 200) {
        Get.snackbar("Success", "Skills saved successfully");
        Get.offAllNamed(AppRoute.jobhome);
      } else {
        Get.snackbar("Error", "Failed to save skills");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong while saving skills");
    }
  }





}








