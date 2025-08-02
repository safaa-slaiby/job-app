import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../Views/Home.dart';
import '../Views/JobSearch.dart';
import '../Views/Saved.dart';
import '../Views/Setting.dart';

class AppController extends GetxController {
  int currentIndex = 0;

  final List<Widget> screens = [
    Container(),
    JobSearch(),
    Saved(),
    Setting(),
  ];

  void changeBottom(int index) {
    currentIndex = index;
    update();  // لازم تنادي update عشان تحدث واجهة GetBuilder
  }
}