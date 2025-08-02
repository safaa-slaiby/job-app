import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../Controllers/LoginController.dart';
import '../Core/Network/Components/components.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Controllers/RegistrationController.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}
class _LogInScreenState extends State<LogInScreen> {

  bool hidePassword = true;
  LoginController _controller=Get.put(LoginController());


 //var emailController = TextEditingController();
 //var passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body:
      SafeArea(
          child: SingleChildScrollView(
            child:
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.login,
                      size: 80,
                      color: Color(0xFF1C2340)),
                  SizedBox(height: 10.0,),
                  Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  SizedBox(height: 20.0,),
                  FormInput(
                    controller:  _controller.email ,
                    label: 'Email Address',
                    prefix: Icons.email,
                    validate: (value) {
                      if (value!.isEmpty) {
                        return 'Please Enter Email Address';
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
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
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

                         _controller.login(context);

                      },
                      child: Text(
                        'Log In',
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
              Text("Or login with", style: TextStyle(fontSize: 16)),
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
                      Text('Don\'t have an account'),
                      TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoute.continueas);
                        },
                        child: Text(
                          'Register Now',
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

      ) ,

    );
  }
}
