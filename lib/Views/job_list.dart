
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/JobHomeController.dart';
import '../Controllers/SettingController.dart';
import '../Controllers/SavedController.dart';
import '../Models/Jobs.dart';


class JobList extends StatefulWidget {




  @override
  State<JobList> createState() => _JobListState();
}

class _JobListState extends State<JobList> {
  late JobHomeController  controller ;
  late SavedController savedController ;

  late SettingController  settingcontroller ;




  @override
  void initState() {
    super.initState();
    controller = Get.put(JobHomeController());
    settingcontroller = Get.put(SettingController());
    savedController = Get.put(SavedController());

  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: GetBuilder<SettingController >(
          builder: (settingcontroller) => Row(
            children: [
              const SizedBox(width: 8),
              const Text("Welcome Back,"),
              const SizedBox(width: 4),
              Text(settingcontroller.user!.name ?? 'No Name',
                //controller.userName.value,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
          ),
        ],
      ),
      body: GetBuilder<JobHomeController>(
        init: JobHomeController(),
        builder: (controller) {

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:
                   [
                      listOfJobs(controller.job),

                    ],
                ),
                    );
              },

          ),
    );
        }







  Widget listOfJobs(List<Job> jobs, {bool isBlueBackground = true}) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: jobs.length,
      itemBuilder: (context, index) {

        final job = jobs[index];
        bool isSaved = savedController.isSaved(job.id);

        return InkWell(
          onTap: () {
            print("Job tapped: ${job.title}");
            Get.toNamed('/jobdetails',  arguments: job);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xFF081A2F),

              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                Image.asset('assets/images/job2.png',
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
                            job.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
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
                                // Navigator.pushNamed(context, '/saved'); // أو AppRoutes.saved
                              },
                            ),




                            //Icon(Icons.bookmark,
                            //_border,
                            //  color:  job.isSaved ? Colors.white : Colors.white24,
                            //Colors.white
                            //),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        '• ${job.job_type}',

                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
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
                              color: Colors.blue,
                              // .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '• ${job.location}',
                              // job.location,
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


        );
      },
    );
  }





}












