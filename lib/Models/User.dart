

import 'dart:convert';

import '../Views/Skills.dart';
import 'Skills.dart';

class User{
  final int? id;
  late String? name;
  final String email;
  final String? phone;
  final String? password;
  final String? gender;
  late String? role;
  final String? profile_photo;
  late String? bio;
  final String? companyname;
  final String? companywebsite;
  final String? resume;
  final String? dateofbirth;
  final String? country;
  final String? street;
  final String? city;
  final String? university;
  late String? location;
  final String? degree;
  final String? startdate;
  final String? enddate;
  String ? token;
  List<Skill>? skills;
 // List<String> skills;
 // List<Map<String, String>> experiences;
 // List<Map<String, String>> educations;





  User({
    this.id,
    this.name,
    required this.email,
    this.phone,
    this.password,
    this.gender,
    this.role,
    this.profile_photo,
    this.bio,
    this.companyname,
    this.companywebsite,
    this.resume,
    this.dateofbirth,
    this.country,
    this.street,
    this.city,
    this.university,
    this.location,
    this.degree,
    this.startdate,
    this.enddate,
    this.token='',

  this.skills ,

    //  required this.skills,
   // required this.experiences,
  //  required this.educations,


  });

  factory User.fromJson(Map<String, dynamic> json) {

    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'] ?? '',
      phone: json['phone'],
      password: json['password'],
      gender: json['gender'],
      role: json['role'],
      profile_photo: json['profile_photo'],
      bio: json['bio'],
      companyname: json['companyname'],
      companywebsite: json['companywebsite'],
      resume: json['resume'],
      dateofbirth: json['dateofbirth'],
      country: json['country'],
      street: json['street'],
      city: json['city'],
      university: json['university'],
      location: json['location'],
      degree: json['degree'],
      startdate: json['startdate'],
      enddate: json['enddate'],
      token: json['token'] ?? '',
      skills: json['skills'] != null
          ? List<Skill>.from(json['skills'].map((x) => Skill.fromJson(x)))
          : [],

    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'gender': gender,
      'dateofbirth': dateofbirth,
      'country': country,
      'street': street,
      'city': city,
      'university': university,
      'location': location,
      'degree': degree,
      'startdate': startdate,
      'enddate': enddate,
      'role': role,
      'profile_photo': profile_photo,
      'bio': bio,
      'companyname': companyname,
      'companywebsite': companywebsite,
      'resume': resume,
      'token': token,
      'skills': skills?.map((s) => {'id': s.id, 'name': s.name}).toList(),
    };
  }

  String toJson() => json.encode(toMap());
}