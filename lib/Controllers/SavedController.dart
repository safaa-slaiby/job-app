import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/Jobs.dart';
import 'package:get/get.dart';

class SavedController  extends GetxController{
  List<Job> savedJobs = [];

  final String _key = 'savedJobs';

  Future<void> loadSavedJobs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key) ?? [];
    savedJobs = jsonList.map((e) => Job.fromJson(json.decode(e))).toList();
  }

  Future<void> saveJob(Job job) async {
    if (!isSaved(job.id)) {
      savedJobs.add(job);
      await _saveToPrefs();
    }
  }

  Future<void> removeJob(int? jobId) async {
    savedJobs.removeWhere((job) => job.id == jobId);
    await _saveToPrefs();
  }

  bool isSaved(int? jobId) {
    return savedJobs.any((job) => job.id == jobId);
  }

  Future<void> toggleSave(Job job) async {
    if (isSaved(job.id)) {
      await removeJob(job.id);
    } else {
      await saveJob(job);
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = savedJobs.map((e) => json.encode(e.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }
}




