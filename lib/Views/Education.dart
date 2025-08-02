import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import '../Controllers/EducationController.dart';
import '../Controllers/LocationController.dart';
import '../Controllers/PersonalContoller.dart';
import '../Core/Network/Components/components.dart';

class Education extends GetView<EducationController> {
  final EducationController _controller = Get.put(
      EducationController());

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
                  'Education',
                  style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                  ),
                ),
                SizedBox(height: 20.0,),
                FormInput(
                  controller:  _controller.university ,
                  label: 'University',
                  prefix: Icons.cast_for_education_outlined,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'Please Enter university';
                    }
                    return null;
                  },
                  type: TextInputType.text,
                ),
                SizedBox(height: 20.0,),
                FormInput(
                  controller:  _controller.location ,
                  label: 'Location',
                  prefix: Icons.streetview_outlined,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'Please Enter location';
                    }
                    return null;
                  },
                  type: TextInputType.text,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                  controller: _controller.degree ,
                  label: 'Degree',
                  prefix: Icons.cast_for_education_outlined,
                  validate: (value) {},
                  type: TextInputType.text,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                  controller: _controller.degree ,
                  label: 'Start Date',
                  prefix: Icons.date_range,
                  validate: (value) {},
                  type: TextInputType.datetime,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                  controller: _controller.enddate ,
                  label: 'End Date',
                  prefix: Icons.date_range,
                  validate: (value) {},
                  type: TextInputType.datetime,
                ),

                SizedBox(height: 15.0,),



                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Color(0xFF1C2340),
                  ),
                  child: MaterialButton(
                    onPressed: (){
                     // _controller.addEducation();
                    },
                    child: Text(
                      'Add More',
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

                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.0),
                    color: Color(0xFF1C2340),
                  ),
                  child: MaterialButton(
                    onPressed: (){
                      Get.toNamed(AppRoute.jobpreferences);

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