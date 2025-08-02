
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/JobHomeController.dart';
import '../Controllers/SettingController.dart';

class Setting extends StatelessWidget {
  Setting({Key? key}) : super(key: key);

  final SettingController controller = Get.put(SettingController());
  final JobHomeController Homecontroller = Get.put(JobHomeController());
  void _showEditDialog({
    required BuildContext context,
    required String title,
    required String initialValue,
    required Function(String) onSave,
  }) {
    TextEditingController textController =
    TextEditingController(text: initialValue);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit $title"),
        content: TextField(
          controller: textController,
          decoration: InputDecoration(hintText: 'Enter new $title'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: Text("Cancel")),
          ElevatedButton(
              onPressed: () {
                onSave(textController.text);
                Navigator.pop(context);
              },
              child: Text("Save")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingController>(builder: (_) {
      if (controller.isLoading) {
        return Center(child: CircularProgressIndicator());
      }

      return Scaffold(
        appBar: AppBar(
          title: Text('Profile Settings'),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: controller.user == null
              ? Center(child: Text('No user data found'))
              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage:
                        AssetImage('assets/profile.jpg'),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 14,
                          child: Icon(Icons.edit, size: 16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                      Text(
                        controller.user!.name ?? 'No Name',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () => _showEditDialog(
                          context: context,
                          title: 'Name',
                          initialValue: controller.user!.name ?? '',
                          onSave: (val) =>controller.updateField('name', val),
                        ),
                      ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16),
                          SizedBox(width: 4),
                          Text(controller.user!.location ?? 'Unknown'),
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () => _showEditDialog(
                              context: context,
                              title: 'Location',
                              initialValue:
                              controller.user!.location ?? '',
                              onSave: (val) => controller.updateField('location', val),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Text(
                        controller.user!.role ?? '',
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 24),

              // Bio
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Bio',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () => _showEditDialog(
                     context: context,
                      title: 'Bio',
                      initialValue: controller.user!.bio ?? '',
                     onSave: (val) => controller.updateField('bio', val),
                    ),
                  )
                ],
              ),
              Text(
                controller.user!.bio ?? '',
                style: TextStyle(fontSize: 14),
              ),

              SizedBox(height: 24),

              // Skills
              Text('Skills',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              controller.user!.skills!.isNotEmpty
                  ? Wrap(
                spacing: 8,
                children: controller.user!.skills!
                    .map((skill) => Chip(label: Text(skill.name)))
                    .toList(),
              )
                  : Text('No skills added'),

              SizedBox(height: 24),

              // Education
              Row(
              children:[
              Text('Education',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () => _showEditDialog(
                        context: context,
                        title: 'Education',
                        initialValue:
                        controller.localEducation ?? '',
                        onSave: (val) =>
                            controller.saveToLocal('education', val),
                      ),
                      icon: Icon(Icons.edit)),
                  IconButton(
                      onPressed: () {
                        // controller.deleteFromLocal('education');
                      },
                      icon: Icon(Icons.delete)),
                ],
              ),
              ],
              ),
              Text(controller.localEducation ?? 'No education added'),

              SizedBox(height: 24),

              // Experience
              Row(
                children: [
              Text('Experience',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              Spacer(),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () => _showEditDialog(
                        context: context,
                        title: 'Experience',
                        initialValue:
                        controller.localExperience ?? '',
                        onSave: (val) =>
                            controller.saveToLocal('experience', val),
                      ),
                      icon: Icon(Icons.edit)),
                  IconButton(
                      onPressed: () {
                        // controller.deleteFromLocal('experience');
                      },
                      icon: Icon(Icons.delete)),
                ],
              ),
              ],
              ),
              Text(controller.localExperience ?? 'No experience added'),

              SizedBox(height: 24),

              // Linked Accounts
              Text('Linked Accounts',
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold,)),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {},
                child: Text('GITHUB',
                    style: TextStyle(fontSize: 16,
                        fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                    color: Colors.blue)),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 48),

                ),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {},
                child: Text('STACKOVERFLOW',
                    style: TextStyle(fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                    color: Colors.blue),),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 48)),
              ),

              SizedBox(height: 24),

              // Logout
              ElevatedButton(
                onPressed: () {
                  Homecontroller.logout();
                },
                child: Text('Log Out',
                    style: TextStyle(fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                    color: Colors.blue),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081A2F),
                  minimumSize: Size(double.infinity, 48),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget buildEditableField({
    required String label,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                border: OutlineInputBorder(),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget buildSimpleEditableField({
    required String label,
    required String initialValue,
    required Function(String) onChanged,
  }) {
    TextEditingController tempController =
    TextEditingController(text: initialValue);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: tempController,
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: label,
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Icon(Icons.edit),
        ],
      ),
    );
  }
}

























