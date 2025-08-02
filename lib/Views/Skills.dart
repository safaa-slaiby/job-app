import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/SkillsController.dart';
import '../Routes/AppRoute.dart';
import '../Models/Skills.dart';

class Skills extends StatefulWidget {
  final int userId;
  final String token;
  Skills({required this.userId, required this.token});

  @override
  _SkillsState createState() => _SkillsState();
}

class _SkillsState extends State<Skills> {

  //Skills({required this.userId}) ;
  late SkillsController controller;


  @override
  void initState() {
    super.initState();
    controller = Get.put(SkillsController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Select Your Skills")),
      body: GetBuilder<SkillsController>(

        builder: (controller) {
          if (controller.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (controller.skills.isEmpty) {
            return Center(child: Text('No skills found'));
          }
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: controller.skills.map((skill) {
                      final isSelected = controller.selectedSkills.contains(skill.id);
                      return ChoiceChip(
                        label: Text(skill.name,
                            style:
                            TextStyle(
                                color: isSelected ? Colors.white : Colors.blue)),
                        selected: isSelected,
                        onSelected: (_) => controller.toggleSkill(skill.id),
                        selectedColor: Color(0xFF1C2340),
                        backgroundColor: Colors.white,
                      );
                    }).toList(),
                  ),
                ),
              ),
              Container(
                width: double.infinity,

                child: Padding(
                  padding: const EdgeInsets.all(16.0),

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF1C2340), // Button color
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                        ),
                    foregroundColor: Colors.white, // Text color
                // Text color
                      ),

                    onPressed: () {
                      controller.saveSkillsForUser(widget.userId, widget.token);
                    },
                    child: Text('Finish'),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}








