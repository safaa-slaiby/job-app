// file: saved_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/SavedController.dart';
import '../Models/Jobs.dart';
import 'package:shared_preferences/shared_preferences.dart';
class Saved extends StatefulWidget {
 // final SavedController controller = Get.put(SavedController());

  Saved({Key? key}) : super(key: key);

  @override
  State<Saved> createState() => _SavedState();
}

class _SavedState extends State<Saved> {
  //final SavedController controller =  Get.put(SavedController());
  final SavedController savedController = Get.find();

  @override
  void initState() {
    super.initState();
    savedController.loadSavedJobs().then((_) {
      setState(() {});
    });
  }

  @override

  Widget build(BuildContext context) {
    final savedJobs = savedController.savedJobs;
    //final jobs = controller.jobs;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // leading: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: CircleAvatar(
        //     backgroundImage: AssetImage('assets/logo.png'),
        //   ),
        // ),
        actions: [
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: CircleAvatar(
          //     backgroundImage: AssetImage('assets/profile.jpg'),
          //   ),
          // ),
        ],
      ),
      body:savedJobs.isEmpty
          ? Center(child: Text('No saved jobs.'))
        //Obx(() => controller.jobs.isEmpty
          : ListView.builder
        //  ? Center(child: Text('No saved jobs.'))
          (
        itemCount: savedJobs.length,
        itemBuilder: (context, index) {
          final job = savedJobs[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child:Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo
                    Image.asset('assets/images/jobs.png',
                        width: 40, height: 40),
                    SizedBox(width: 12),

                    // Job Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Bookmark
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '• ${job.title}',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF081A2F),
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  await savedController.removeJob(job.id);
                                  setState(() {});
                                },
                                child: Icon(Icons.bookmark,
                                    color: Colors.black87),
                              ),
                            ],
                          ),
                          SizedBox(height: 4),
                          Text(
                            '• ${job.job_type}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(height: 12),

                          // Location & Type
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Color(0xFF081A2F),
                                     // .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '• ${job.location}',

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              Spacer(),
                              Text(
                                '• ${job.job_type}',
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 13,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                '• ${job.status}',
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),

    );
  }
}










