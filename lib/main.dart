import 'package:flutter/material.dart';
import 'package:jobmoduleapp/Views/on_boarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Routes/AppPage.dart';
import 'Routes/AppRoute.dart';
import 'package:get/get.dart';

// void main() {
//   runApp(const MyApp());
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  // اقرأ هل أول مرة يفتح المستخدم التطبيق؟
  final bool isFirstTime = prefs.getBool('is_first_time') ?? true;

  // اختار أول صفحة بناءً على الحالة
  String initialRoute = isFirstTime ? AppRoute.onboarding : AppRoute.login;

  runApp(MyApp(initialRoute: initialRoute));
}
class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key,  required this.initialRoute});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(

      debugShowCheckedModeBanner:false,
      initialRoute: initialRoute,
      //AppRoute.continueas,
      //login,
      getPages: AppPage.pages,
   // home: OnBoardingScreen(),
    );
  }
}


