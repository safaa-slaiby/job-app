import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Models/Jobs.dart';
import '../Controllers/JobSearchController.dart';


class JobSearch extends StatefulWidget {
  @override
  State<JobSearch> createState() => _JobSearchState();
}

class _JobSearchState extends State<JobSearch> {
  final JobSearchController controller = Get.put(JobSearchController());
  @override
  void initState() {
    super.initState();
    controller.fetchJobs();
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Find Job')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GetBuilder<JobSearchController>(
            builder: (controller) {
              return
        Column(
          children: [
            TextField(
              controller: controller.keywordController,
              decoration: InputDecoration(
                hintText: 'Search by job title or type',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: controller.locationController,
              decoration: InputDecoration(
                hintText: 'Location',
                prefixIcon: Icon(Icons.location_on),
              ),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  controller.findJobs();
                });
              },
              child: Text('Find Job'),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: controller.filteredJobs.length,
                itemBuilder: (context, index) {
                  final job = controller.filteredJobs[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      title: Text(job.title),
                      subtitle: Text('${job.job_type} • ${job.location}'),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {

                              Get.toNamed('/jobdetails',  arguments: job);


                      },
                    ),
                  );
                },
              ),
            ),



          ],
        );
            },
        ),
      ),
    );
  }

    Widget sectionTitle(String title, {required VoidCallback onTap}) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: onTap, child: const Text("View all")),
        ],
      );
    }

    Widget listOfJobs(List<Job> jobs, {bool isBlueBackground = true}) {
      //bool isSaved = savedController.isSaved;
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: jobs.length >= 3 ? 3 : jobs.length,
        itemBuilder: (context, index) {
          final job = jobs[index];

          return InkWell(
            onTap: () {
              print("Job tapped: ${job.title}");
              Get.toNamed('/jobdetails', arguments: job);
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
                              job.title,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            GestureDetector(
                                onTap: () {}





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
                              '• ${job.type}',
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










