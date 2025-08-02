import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import '../Controllers/JobDetailsController.dart';
import '../Controllers/JobHomeController.dart';
import '../Controllers/JobPreferencesController.dart';
import '../Models/Jobs.dart';
import 'package:file_selector/file_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Controllers/SavedController.dart';
class JobDetails extends StatefulWidget {
  @override
  _JobDetailsState createState() => _JobDetailsState();
}

class _JobDetailsState extends State<JobDetails> with SingleTickerProviderStateMixin {
  late final Job job;
  late JobHomeController  controller ;
  late SavedController savedController ;


  late TabController _tabController;
  int _selectedIndex = 0;
  final jobDetailsController = Get.find<JobDetailsController>();
int? userId;

  @override
  void initState() {
    super.initState();
    job = Get.arguments as Job;
    _tabController = TabController(length: 2, vsync: this);
    Get.put(JobPreferencesController());
    savedController = Get.put(SavedController());

    _loadUserId();

  }
  void _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('user_id');
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _shareJob(){
    final String message ='${job.title} ';
    Share.share(message);
  }

  @override
  Widget build(BuildContext context) {
    bool isSaved = savedController.isSaved(job.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFF1C2340), // نفس لون الخلفية
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
        actions: [
          GestureDetector(
            onTap: ()=> controller.toggleSave(job),

            child:
            IconButton(
              icon: Icon(
                isSaved ? Icons.bookmark : Icons.bookmark_border,
                color: job.isSaved ? Colors.white : Colors.white24,
              ),
              onPressed: () async {
                await savedController.toggleSave(job);

                setState(() {});
              },
            ),




          ),
          IconButton(
            icon: Icon(Icons.share, color: Colors.white),
            onPressed: () {
              _shareJob();
            },
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Color(0xFF1C2340),
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Image.asset('assets/images/job1.png',
                    width: 40, height: 40),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• ${job.title}', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      Text('• ${job.job_type}', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          _buildTag('• ${job.location}'),
                          _buildTag('Fulltime'),
                          _buildTag( '• ${job.status}',),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Color(0xFF1C2340),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Color(0xFF1C2340),
              tabs: [
                Tab(text: 'Description'),
                Tab(text: 'About Us'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _descriptionTab(),
                Center(child: Text('About Us content...')),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1C2340),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                // Check if userId and job are not null before proceeding

                if (userId != null && job != null) {
                  showApplicationForm(context, job!.id ?? 0, userId!);
                } else {
                  Get.snackbar("Error", "User ID or Job details are missing.");
                }
              },
              child: Text('Apply', style: TextStyle(fontSize: 18)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF1C2340),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.indigo.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: TextStyle(color: Colors.white)),
    );
  }

  Widget _descriptionTab() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text('Job Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 12),
        Text(
        '• ${job.description}',
          style: TextStyle(fontSize: 14),
        ),
        SizedBox(height: 16),
        Text('Skills & Responsibilities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        _bulletPoint('Experience adapting to device, network, and user constraints.'),
        _bulletPoint('Experience with applied research and/or product development.'),
        _bulletPoint('Experience solving problems and identifying opportunities.'),
        _bulletPoint('Ability to do end-to-end design from concept to launch.'),
        _bulletPoint('Strong verbal, written, and visual communication skills.'),
        SizedBox(height: 16),
        Text('Responsibilities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        _bulletPoint('Deliver meaningful product experiences.'),
        _bulletPoint('Design mobile products and services, and launch products to the market.'),
        _bulletPoint('Work closely with researchers to find new opportunities.'),
        _bulletPoint('Form partnerships with internal counterparts.'),
      ],
    );
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: TextStyle(fontSize: 18)),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
  }





  void showApplicationForm(BuildContext context, int jobId, int userId) {
    final jobDetailsController = Get.find<JobDetailsController>();
    final TextEditingController coverLetterController = TextEditingController();
    String fileName = '';
    File? selectedFile;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
              top: 24,
              left: 16,
              right: 16,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Apply for Job",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),

                  Text(fileName.isEmpty ? "No file selected" : "Selected: $fileName"),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () async {
                      final XFile? file = await openFile(
                        acceptedTypeGroups: [
                          XTypeGroup(label: 'PDF', extensions: ['pdf']),
                        ],
                      );
                      if (file != null) {
                        setState(() {
                          selectedFile = File(file.path);
                          fileName = file.name;
                        });
                      }
                    },
                    child: Text("Choose Resume (PDF)"),
                  ),

                  SizedBox(height: 20),

                  TextField(
                    controller: coverLetterController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Write your cover letter...",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      if (selectedFile != null &&
                          coverLetterController.text.trim().isNotEmpty) {
                        jobDetailsController.submitApplication(
                          jobId: jobId,
                          userId: userId,
                          coverLetter: coverLetterController.text.trim(),
                          resumeFile: selectedFile!,
                        );
                        Navigator.pop(context);
                      } else {
                        Get.snackbar("Missing Info", "Please upload a resume and write a cover letter.");
                      }
                    },
                    child: Text("Submit Application"),
                  ),

                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }


}
