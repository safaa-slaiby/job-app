import 'package:get/get.dart';
import 'package:jobmoduleapp/Bindings/EducationBinding.dart';
import 'package:jobmoduleapp/Bindings/JobPostBinding.dart';
import 'package:jobmoduleapp/Views/Education.dart';
import 'package:jobmoduleapp/Views/Job_preferences.dart';
import 'package:jobmoduleapp/Views/Post_Job.dart';
import 'package:jobmoduleapp/Views/Skills.dart';
import '../Bindings/ContinueasBinding.dart';
import '../Bindings/JobDetailBinding.dart';
import '../Bindings/JobListBinding.dart';
import '../Bindings/JobPreferencesBinding.dart';
import '../Bindings/JobSearchBinding.dart';
import '../Bindings/LocationBinding.dart';
import '../Bindings/PersonalBinding.dart';
import '../Bindings/SavedBinding.dart';
import '../Bindings/SettingBinding.dart';
import '../Bindings/SkillsBinding.dart';
import '../Views/Continueas.dart';
import '../Views/Job_Details.dart';
import '../Views/Location.dart';
import '../Views/Login.dart';
import 'package:jobmoduleapp/Views/Registration.dart';
import 'package:jobmoduleapp/Bindings/LoginBinding.dart';
import 'package:jobmoduleapp/Bindings/RegistrationBinding.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';
import 'package:jobmoduleapp/Views/Home.dart';
import 'package:jobmoduleapp/Bindings/HomeBinding.dart';
import 'package:jobmoduleapp/Bindings/PreviewJobBinding.dart';

import '../Views/Personal_Information.dart';
import '../Views/PreviewJob.dart';
import '../Views/Saved.dart';
import '../Views/JobSearch.dart';
import '../Views/Setting.dart';
import '../Views/job_list.dart';
import '../Views/on_boarding_screen.dart';

class  AppPage{


  static final List<GetPage> pages =[
    GetPage(name: AppRoute.register, page: ()=> Registration(), binding: RegistrationBinding()),
    GetPage(name: AppRoute.login, page: ()=> LogInScreen(), binding: LoginBinding()),
    GetPage(name: AppRoute.jobhome, page: ()=> Home(), binding: HomeBinding()),
    GetPage(name: AppRoute.personalinformation, page: ()=> PersonalInformation(), binding: PersonalBinding()),
    GetPage(name: AppRoute.location, page: ()=> Location(), binding: LocationBinding()),
    GetPage(name: AppRoute.education, page: ()=> Education(), binding: EducationBinding()),
    GetPage(name: AppRoute.jobpreferences, page: ()=> JobPreferences(), binding: JobPreferencesBinding()),
    GetPage(name: AppRoute.skills, page: (){
      final args = Get.arguments as Map<String, dynamic>;
      return Skills(
        userId: args['user'] ,// Default to 0 if not provided
      token: args['token'] ?? '', // Default to empty string if not provided
      );
  },
      binding: SkillsBinding()),
    //=> Skills(), binding: SkillsBinding()),
    GetPage(name: AppRoute.postjob, page: ()=> PostJob(), binding: JobpostBinding()),
    GetPage(name: AppRoute.continueas, page: ()=> UserTypeSelection(), binding: ContinueasBinding()),
    GetPage(name: AppRoute.previewjob, page: ()=> PreviewJob(), binding: PreviewJobBinding()),
    GetPage(name: AppRoute.saved, page: ()=> Saved(), binding: SavedBinding()),
    GetPage(name: AppRoute.jobdetails, page: ()=> JobDetails(), binding: JobDetailBinding()),
    GetPage(name: AppRoute.setting, page: ()=> Setting(), binding: SettingBinding()),
    GetPage(name: AppRoute.jobsearch, page: ()=> JobSearch(), binding: JobSearchBinding()),
    GetPage(name: AppRoute.joblist, page: ()=> JobList(), binding: JobListBinding()),
    GetPage(
      name: AppRoute.onboarding,
      page: () => OnBoardingScreen(),
    ),
  ];


}

