import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import '../Controllers/EducationController.dart';
import '../Controllers/JobPreferencesController.dart';
import '../Controllers/LocationController.dart';
import '../Controllers/PersonalContoller.dart';
import '../Core/Network/Components/components.dart';

class PostJob extends GetView<JobPreferencesController> {
  final JobPreferencesController _controller = Get.put(
      JobPreferencesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child:
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  'Job Preferences',
                  style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                  ),
                ),
                SizedBox(height: 20.0,),
                // FormInput(
                //      controller:  _controller.jobcatgeory ,
                //       label: 'Full Name',
                //       prefix: Icons.work_outline,
                //       validate: (value) {
                //         if (value!.isEmpty) {
                //           return 'Please Enter Full Name';
                //         }
                //         return null;
                //       },
                //       type: TextInputType.text,
                //     ),
                //     SizedBox(height: 20.0,),
                //     FormInput(
                //       controller:  _controller.perday ,
                //       label: 'Email Address',
                //       prefix: Icons.money,
                //       validate: (value) {
                //         if (value!.isEmpty) {
                //           return 'Please Enter salary';
                //         }
                //         return null;
                //       },
                //       type: TextInputType.text,
                //     ),
                //     SizedBox(height: 15.0,),
                //     FormInput(
                //       controller: _controller.minsalary ,
                //       label: 'Min',
                //       prefix: Icons.money,
                //       validate: (value) {},
                //       type: TextInputType.number,
                //     ),
                //     SizedBox(height: 15.0,),
                //     FormInput(
                //       controller: _controller.maxsalary ,
                //       label: 'Max',
                //       prefix: Icons.date_range,
                //       validate: (value) {},
                //       type: TextInputType.number,
                //     ),

                SizedBox(height: 15.0,),




                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Color(0xFF1C2340),
                  ),
                  child: MaterialButton(
                    onPressed: (){
                      Get.toNamed(AppRoute.previewjob);


                    },
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15.0,),


              ],

            ),

          ),

        ),

      ) ,
    );
  }
}