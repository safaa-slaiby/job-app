import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import '../Core/Network/Components/components.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}


class _RegistrationState extends State<Registration>  {
  final userType = Get.arguments as String;
  final _formKey = GlobalKey<FormState>();

  bool hidePassword = true;
 // late RegistrationController _controller;
 late RegistrationController _controller ;
  @override
  void initState() {
    super.initState();
   // final userType = Get.arguments ?? 'jobseeker';
  //  _controller = Get.put(RegistrationController());
    //_controller.userRole = userType;
  //  _controller.userRole = userType;
    _controller = Get.find<RegistrationController>();
  }
//final TextEditingController namController = TextEditingController();
 // final TextEditingController emailController = TextEditingController();
  //final TextEditingController passwordController = TextEditingController();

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
                Icon(Icons.login,
                    size: 80,
                    color: Colors.lightBlue),
                SizedBox(height: 10.0,),
                Text(
                  'Register',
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
                   if (value == null || value.trim().isEmpty) {
                     return 'Please enter Full Name';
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
                 if (value == null || value.trim().isEmpty) {
                   return 'Please enter Email Address';
                 }
                 if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                   return 'Please enter a valid Email';
                 }
                 return null;
                },
                 type: TextInputType.emailAddress,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                controller: _controller.password ,
                  label: 'password',
                  prefix: Icons.lock,
                  suffix: hidePassword ? Icons.visibility_off : Icons.visibility,
                  suffixClicked: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  validate: (value) {if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;},
                  type: TextInputType.visiblePassword,
                  hidePassword: hidePassword,
                ),
                SizedBox(height: 15.0,),
                FormInput(
                controller: _controller.password ,
                  label: 'Confirm password',
                  prefix: Icons.lock,
                  suffix: hidePassword ? Icons.visibility_off : Icons.visibility,
                  suffixClicked: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                  validate: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    }
                    if (value != _controller.password.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  type: TextInputType.visiblePassword,
                  hidePassword: hidePassword,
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
            _controller.register(context);
    } else {
      print('Validation failed');
    }

              //  if (userType == "Job Seeker") {
                 // _controller.register(context);
                    //  print("Name: ${namController.text}");
                     // print("Email: ${emailController.text}");
                     // print("Password: ${passwordController.text}");
                    //  print("User Role: ${controller.userRole}");
               // Get.toNamed(AppRoute.personalinformation);
                //} else if (userType == "Company") {
               // _controller.register(context);
            
                  //  Get.toNamed(AppRoute.postjob);
                //}
                    },
                    child: Text(
                      'Register',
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
                Text("Or Register with", style: TextStyle(fontSize: 16)),
                SizedBox(height: 10),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Google
                    IconButton(
                      icon: FaIcon(FontAwesomeIcons.google, color: Colors.red),
                      onPressed: () {
                        // Add your Google sign-in function here
                      },
                    ),
            
                    // Facebook
                    IconButton(
                      icon: FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
                      onPressed: () {
                        // Add your Facebook sign-in function here
                      },
                    ),
            
                    // LinkedIn
                    IconButton(
                      icon: FaIcon(FontAwesomeIcons.linkedin, color: Colors.blueAccent),
                      onPressed: () {
                        // Add your LinkedIn sign-in function here
                      },
                    ),
                  ],),
                SizedBox(height: 10),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account'),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoute.login);
                      },
                      child: Text(
                        'LogIn',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            
            ),
          ),

        ),

      ),

    ) ,
    );
  }
}