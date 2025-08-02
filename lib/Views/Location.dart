import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import '../Controllers/LocationController.dart';
import '../Controllers/PersonalContoller.dart';
import '../Core/Network/Components/components.dart';

class Location extends GetView<LocationController> {
  final LocationController _controller = Get.put(
      LocationController());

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
                  'Location',
                  style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                  ),
                ),
                SizedBox(height: 20.0,),
                FormInput(
                  controller:  _controller.country ,
                  label: 'Country',
                  prefix: Icons.add_location_alt,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'Please Enter Your Country';
                    }
                    return null;
                  },
                  type: TextInputType.text,
                ),
                SizedBox(height: 20.0,),
                FormInput(
                  controller:  _controller.street ,
                  label: 'Street Address',
                  prefix: Icons.streetview_outlined,
                  validate: (value) {
                    if (value!.isEmpty) {
                      return 'Please Enter street Address';
                    }
                    return null;
                  },
                  type: TextInputType.text,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                  controller: _controller.city ,
                  label: 'City',
                  prefix: Icons.location_city,
                  validate: (value) {},
                  type: TextInputType.text,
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
                      Get.toNamed(AppRoute.education);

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