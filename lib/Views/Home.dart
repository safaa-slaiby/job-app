
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/JobHomeController.dart';
import '../Controllers/SavedController.dart';
import '../Controllers/SettingController.dart';
import '../Controllers/appController.dart';
import '../Models/Jobs.dart';


import 'package:carousel_slider/carousel_slider.dart';
//import 'package:carousel_slider/carousel_controller.dart' as cs;







class Home extends StatefulWidget {




  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
late JobHomeController  controller ;

late SettingController  settingcontroller ;

late AppController appcontroller ;
late SavedController savedController ;


  // final List<Map<String, String>> jobList = [
  //   {
  //     'logo': 'assets/twitter.png',
  //     'title': 'Senior Product Designer',
  //     'company': 'Twit',
  //     'location': 'Pune',
  //     'type': 'Part Time',
  //     'schedule': 'Hybrid',
  //   },
  //   {
  //     'logo': 'assets/spotify.png',
  //     'title': 'Senior Product Designer',
  //     'company': 'Spotify',
  //     'location': 'Pune',
  //     'type': 'Part Time',
  //     'schedule': 'Hybrid',
  //   },
  //   {
  //     'logo': 'assets/netflix.png',
  //     'title': 'Senior Product Designer',
  //     'company': 'Netflix',
  //     'location': 'Mumbai',
  //     'type': 'Part Time',
  //     'schedule': 'Hybrid',
  //   },
  // ];



  @override
  void initState() {
    super.initState();
    controller = Get.put(JobHomeController());
    settingcontroller = Get.put(SettingController());
    appcontroller = Get.put(AppController());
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
            return GetBuilder<AppController>(
        builder: (_) {
      if (appcontroller.currentIndex == 0) {
        return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle("Followed by you", onTap: controller.viewAllFollowed),
            CarouselSlider(
              options: CarouselOptions(
                height: 180,
                enlargeCenterPage: true,
                enableInfiniteScroll: false,
              ),
             items: buildJobCardsCarousel(controller.job),


            ),

            const SizedBox(height: 20),

            sectionTitle("Recently added", onTap: controller.viewAllRecentlyAdded),
            listOfJobs(controller.job),

            const SizedBox(height: 20),

            sectionTitle("Recommended for you", onTap: controller.viewAllRecommended),
            listOfJobs(controller.job, isBlueBackground: true),

            const SizedBox(height: 60),


          ],

        ),

      );  } else {
          return appcontroller.screens[appcontroller.currentIndex];
          }
        },
      );
          },
      ),

      drawer:  Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: (){
             controller.logout();
                //controller.logout();
              },
              child: Icon(Icons.logout),
            )
          ],
        ),
      ),
      bottomNavigationBar: GetBuilder<AppController>(
        builder: (_) {
      return BottomNavigationBar(
        backgroundColor: Color(0xFF081A2F),
        type: BottomNavigationBarType.fixed,
       currentIndex: appcontroller.currentIndex,
        onTap:(index) { appcontroller.changeBottom(index);},
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Saved'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      );
    },
    ),







    );

  }

  Widget sectionTitle(String title, {required VoidCallback onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(onPressed: onTap, child: const Text("View all")),
      ],
    );
  }

  Widget listOfJobs(List<Job> jobs, {bool isBlueBackground = true}) {
    final SavedController savedController = Get.find();

    //bool isSaved = savedController.isSaved;
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: jobs.length>=3 ? 3 : jobs.length,
      itemBuilder: (context, index) {

        final job = jobs[index];
        bool isSaved = savedController.isSaved(job.id);
        return InkWell(
          onTap: () {
            print("Job tapped: ${job.title}");
            Get.toNamed('/jobdetails',  arguments: job);
         // => controller.goToJobDetails(job),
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
                            style:  TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          GestureDetector(
                            onTap: ()=> controller.toggleSave(job),
                          //  },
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
                      Text('',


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

  List<Widget> buildJobCardsCarousel(List<Job> jobs) {
    return jobs.map((job) {
      return InkWell(
        onTap: ()  {
          print("Job tapped: ${job.title}");
          Get.toNamed('/jobdetails',  arguments: job);

        },
        child: Container(
          width: 300, // important for proper layout in carousel
          margin: const EdgeInsets.symmetric(horizontal: 8),
          padding: const EdgeInsets.all(12),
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/images/job2.png', width: 40, height: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          job.title,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        const Icon(Icons.bookmark_border, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('',

                      style: const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '• ${job.location}',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 13),
                          ),
                        ),
                        const Spacer(),
                        Text('• ${job.job_type}',
                            style: TextStyle(
                                color: Colors.grey[400], fontSize: 13)),
                        const SizedBox(width: 8),
                        Text('• ${job.status}',
                            style: TextStyle(
                                color: Colors.grey[400], fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }




}












