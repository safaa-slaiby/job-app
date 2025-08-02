import 'dart:convert';
import '../Models/User.dart';
import 'Category.dart';

class Job {
  int? id;
  int? user_id;
  final String title;
  String? description;
  final String? company;
  final String location;
  final String ? type;
  final String ? mode;
  final String ? salary_range;
  final String ? status;
  final String ? contractType;
  final String ? job_type;
  final int ? is_premium;
  final Category? category;
  bool isSaved;
  final User? user;

  Job({
    this.user,
    required this.title,
    this.company,
    required this.location,
    this.type,
    this.mode,
    required this.salary_range,
    this.contractType,
    this.job_type,
    required this.description,
    this.id,
    this.is_premium,
    required this.status,
    this.user_id,
  this.category,
    this.isSaved = false,
  });


  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      title: json['title'] ?? '',
      company: json['company'] ?? '',
      location: json['location'] ?? '',
      type: json['type'],
      mode: json['mode'],
      salary_range: json['salary_range'] != null ? json['salary_range'].toString() : null,


      contractType: json['contractType'],
      job_type: json['job_type'],
      description: json['description'],
      id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
      user_id: json['user_id'] != null ? int.tryParse(
          json['user_id'].toString()) : null,
      status: json['status'],
      is_premium: json['is_premium'],

      category: json['category'] != null ? Category.fromJson(json['category']) : null,


      // logoPath: json['logoPath'],
      //  logoPath: json['logoPath'],
    );
  }

    Map<String, dynamic> toJson() {
      return {
        'user_id': user_id,
        'title': title,
        'company': company,
        'location': location,
        'type': type,
        'mode': mode,
        'salary_range': salary_range,
        'contractType': contractType,
        'job_type': job_type,
        'description': description,
        'id': id,
        'status': status,
        'is_premium': is_premium,
        'category_id': category?.id,

        //'logoPath': logoPath,
      };
    }

    @override
    String toString() => json.encode(toJson());
  }




  class JobModel {
  final bool success;
  final List<Job> data;

  JobModel({required this.success, required this.data});

  factory JobModel.fromJson(Map<String, dynamic> json) {
  var list = json['data'] as List;

  List<Job> JobList = list.map((i) => Job.fromJson(i)).toList();

  return JobModel(
  success: json['success'],
  data: JobList,
  );
  }
  }
//final job = Job.fromJson(jsonData);


































