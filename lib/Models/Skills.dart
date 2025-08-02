
import 'dart:convert';

class Skill {
  final int id;
  final String name;
  final Map<String, dynamic>? pivot;
  bool isSelected;

  Skill({required this.id, required this.name, this.isSelected =false, this.pivot});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ,
      name: json['name'] ?? '',
      pivot: json['pivot'] ?? {} ,

    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'pivot': pivot,
    };
  }
}
class SkillsModel {
  final bool success;
  final List<Skill> data;

  SkillsModel({required this.success, required this.data});

  factory SkillsModel.fromJson(Map<String, dynamic> json) {
    var list = json['data'] as List;

    List<Skill> skillsList = list.map((i) => Skill.fromJson(i)).toList();

    return SkillsModel(
      success: json['success'],
      data: skillsList,
    );
  }
}











