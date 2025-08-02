import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jobmoduleapp/Core/Network/Components/components.dart';
import 'package:jobmoduleapp/Views/Login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../Routes/AppRoute.dart';
import 'Continueas.dart';




class BoardingModel{
  final String title;
  final String body;
  final String image;

  BoardingModel({
    required this.body,
    required this.image,
    required this.title
  });

}


class OnBoardingScreen extends StatefulWidget {

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<BoardingModel> boarding =[
    BoardingModel(
        title: 'Apply for jobs easily',
        image: 'assets/images/Boarding1.jpg',
        body: 'millions  of dream jobs available for your special career today'),
    BoardingModel(
        title: 'Hired in dream company',
        image: 'assets/images/boarding2.jpg',
        body: 'Get a job at your dream company very easily without confusing'),
    BoardingModel(
        title: 'Enjoy your work right now ',
        image: 'assets/images/boarding3.jpg',
        body: 'Achieve your dreams and career in the workplace you desire'),
  ];

  var boardController= PageController();

  bool isLast =false;

  bool ? onBoarding = null;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,

        actions: [
          TextButton(
            onPressed: () async{
              final prefs = await SharedPreferences.getInstance();
              await prefs.setBool('is_first_time', false);
              Get.offAllNamed(AppRoute.continueas);
             // navigateAndFinish(context, LogInScreen());
                  },
            child: Text(
              'Skip',
              style: TextStyle(
                color: Colors.white,
                fontWeight:   FontWeight.bold,
                fontSize: 20.00,
                fontFamily: 'Roboto',

              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Column(
          children:[
            Expanded(
              child: PageView.builder(
                onPageChanged: (index) {
                  if (index == boarding.length - 1) {
                    setState(() {
                      isLast = true;
                    });
                  } else {
                    setState(() {
                      isLast = false;
                    });
                  }
                },
                controller: boardController,
                itemBuilder: (context, index) => buildBoardingItem(boarding[index]),
                itemCount: boarding.length,
              ),
            ),
            SizedBox(
              height: 20.0,
            ),


          ]

        ),
      ),
    );
  }

  Widget buildBoardingItem (BoardingModel model) => Stack(
    children: [
      // Background image
      SizedBox.expand(
        child: Image.asset(
          '${model.image}',
          fit: BoxFit.cover,
        ),
      ),

      // Content on top of image
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Xport Jobs',
              style: TextStyle(
                fontSize: 48.0,
                fontWeight:  FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Roboto',
              ),),
            SizedBox(
              height: 20.0,),
            Text('${model.title}',
              style: TextStyle(
                fontSize: 38.0,
                fontWeight:  FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Roboto',
              ),),
            SizedBox(
              height: 30.0,),
            Text('${model.body}',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight:  FontWeight.bold,
                color : Colors.white,
                fontFamily: 'Roboto',


              ),),
          ],
        ),

      ),
      Expanded(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
              [
                SmoothPageIndicator(
                  controller: boardController,
                  count: boarding.length,
                  effect: ExpandingDotsEffect
                    (
                    dotColor: Colors.grey,
                    activeDotColor: Color(0xFF1C2340),
                    dotHeight: 5.0,
                    dotWidth: 35.0,
                    spacing: 5.0,
                  ),
                ),

                Spacer(),
                FloatingActionButton.extended(
                  onPressed: () async {
                    if(isLast){
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('is_first_time', false);
                      Get.offAllNamed(AppRoute.continueas);
                      //navigateAndFinish(context, UserTypeSelection());
                    }
                    else
                    {
                      boardController.nextPage(
                        duration: Duration(
                          milliseconds: 750,
                        ),
                        curve: Curves.fastEaseInToSlowEaseOut,
                      );
                    }


                  },
                  label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children:[
                        Text('Get Started',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                          ),),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                      ]
                  ),
                  backgroundColor: Color(0xFF1C2340),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
