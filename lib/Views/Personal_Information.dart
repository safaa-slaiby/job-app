import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import '../Controllers/PersonalContoller.dart';
import '../Core/Network/Components/components.dart';

class PersonalInformation extends GetView<PersonalController> {
  final PersonalController _controller = Get.put(
      PersonalController());
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child:
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Pesonal Information',
                    style: TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  SizedBox(height: 20.0,),
                  FormInput(
                    controller:  _controller.name ,
                    label: 'Full Name',
                    prefix: Icons.person,
                    validate: (value) {
                      if (value!.isEmpty) {
                        return 'Please Enter Full Name';
                      }
                      return null;
                    },
                    type: TextInputType.name,
                  ),
                  SizedBox(height: 20.0,),
                  FormInput(
                    controller:  _controller.email ,
                    label: 'Email Address',
                    prefix: Icons.email,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Email Address';
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                        return 'Please Enter a valid Email';
                      }
                      return null;
                    },
                      //if (value!.isEmpty) {
                      //  return 'Please Enter Email Address';
                    //  }
                     // return null;
                  //  },
                    type: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 15.0,),
                  FormInput(
                    controller: _controller.bio ,
                    label: 'Bio',
                    prefix: Icons.description,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Bio';
                      }
                      return null;
                    },
                    type: TextInputType.text,
                  ),
                  // FormInput(
                  //   controller: _controller.phonenumber ,
                  //   label: 'Phone Number',
                  //   prefix: Icons.phone_android,
                  //   validate: (value) {},
                  //   type: TextInputType.phone,
                  // ),
                  SizedBox(height: 15.0,),
                  // FormInput(
                  //   controller: _controller.gender ,
                  //   label: 'Gender',
                  //   prefix: Icons.transgender,
                  //   validate: (value) {},
                  //   type: TextInputType.text,
                  // ),
                  FormInput(
                    controller: _controller.companyname ,
                    label: 'Company name',
                    prefix: Icons.description,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Company Name';
                      }
                      return null;
                    },
                    type: TextInputType.text,
                  ),
                  SizedBox(height: 15.0,),
                  // FormInput(
                  //   controller: _controller.dateofbirth ,
                  //   label: 'Date of Birth',
                  //   prefix: Icons.date_range,
                  //   validate: (value) {},
                  //   type: TextInputType.datetime,
                  // ),
              
                  FormInput(
                    controller: _controller.companywebsite ,
                    label: 'Company Website URL',
                    prefix: Icons.description,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Enter Company Website URL';
                      }
                      bool validUrl = Uri.tryParse(value)?.hasAbsolutePath ?? false;
                      bool validScheme = value.startsWith('http://') || value.startsWith('https://');
                      if (!validUrl || !validScheme) {
                        return 'Please enter a valid URL starting with http:// or https://';
                      }
                      return null;
              
                    },
                    type: TextInputType.text,
                  ),
                  SizedBox(height: 15.0,),
                  // FormInput(
                  //   controller: _controller.resume ,
                  //   label: 'Resume URL',
                  //   prefix: FontAwesomeIcons.file,
                  //   validate: (value) {},
                  //   type: TextInputType.text,
                  // ),
                  // SizedBox(height: 15.0,),
              
                  FormInput(
                    controller: _controller.location ,
                    label: 'Location',
                    prefix: Icons.location_on,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter Location';
                      }
                      return null;
                    },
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
    if (_formKey.currentState!.validate()) {

                      _controller.personalinformation(context);
    } else {
      print('Validation failed');
    }
              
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
              
                  SizedBox(height: 10),
              
              
                ],
              
              ),
            ),

          ),

        ),

      ) ,
    );
  }
}