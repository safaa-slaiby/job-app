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
import '../Models/Category.dart';

class JobPreferences extends StatefulWidget {
  State<JobPreferences> createState() => _JobPreferencesState();
}
class _JobPreferencesState extends State<JobPreferences> {


  final JobPreferencesController _controller = Get.put(
      JobPreferencesController());
  final _formKey = GlobalKey<FormState>();

  String? selectedjobType;
  String? selectedlocation;
  String? selectedstatus;
  List<String> selectedCategory = [];
  List<String> jobTypes = ['Full Time', 'Part Time', 'Contract' ,'freelance'];
  List<String> locations = ['Qatar', 'Lebanon', 'UAE', 'Egypt', 'Jordan', 'KSA',
    'USA', 'Canada', 'UK', 'Germany', 'France', 'Italy', 'Spain', 'Australia',
    'India', 'China', 'Japan', 'South Korea', 'Brazil', 'Mexico', 'Argentina'];
  List<String> status = ['Open', 'immediately']; // List<String> categories = ['Engineering', 'Marketing', 'Sales', 'Finance',
  //   'Human Resources', 'Information Technology', 'Customer Service',
  //   'Healthcare', 'Education', 'Legal', 'Manufacturing', 'Retail',
  //   'Hospitality', 'Construction', 'Transportation', 'Real Estate',
  //   'Telecommunications', 'Media and Entertainment', 'Non-Profit',
  //   'Government'];
 // List<Category> categories = Get.find<JobPreferencesController>().categories;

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
                    'Job Preferences',
                    style: TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  SizedBox(height: 20.0,),
              FormInput(
                   controller:  _controller.title ,
                    label: 'Job Title',
                    prefix: Icons.work_outline,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter job title';
                      }
                      return null;
                    },
                    type: TextInputType.text,
                  ),
                  SizedBox(height: 20.0,),

                  FormInput(
                    controller:  _controller.description ,
                    label: 'Description',
                    prefix: Icons.description,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter job description';
                      }
                      return null;
                    },
                    type: TextInputType.text,
                  ),
                  SizedBox(height: 15.0,),
                  FormInput(
                    controller: _controller.salary_range ,
                    label: 'Min Salary(\$)',
                    prefix: Icons.attach_money,
                    validate: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter minimum salary';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter a valid number';
                      }
                      return null;
                    },
                    type: TextInputType.number,
                  ),
                  SizedBox(height: 15.0,),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Job Type',
                      prefixIcon: Icon(Icons.work_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                    ),
                    value: selectedjobType,
                    items: jobTypes.map((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedjobType = newValue;
                        _controller.job_type.text = newValue!;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select job type';
                      }
                      return null;
                    },
                  ),
                  // FormInput(
                  //   controller: _controller.job_type ,
                  //   label: 'Max',
                  //   prefix: Icons.date_range,
                  //   validate: (value) {},
                  //   type: TextInputType.number,
                  // ),

                  SizedBox(height: 15.0,),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Location',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                    ),
                    value: selectedlocation,
                    items: locations.map((String location) {
                      return DropdownMenuItem<String>(
                        value: location,
                        child: Text(location),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedlocation = newValue;
                        _controller.location.text = newValue!;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select location';
                      }
                      return null;
                    },
                  ),
                  // FormInput(
                  //   controller: _controller.location ,
                  //   label: 'Max',
                  //   prefix: Icons.date_range,
                  //   validate: (value) {},
                  //   type: TextInputType.number,
                  // ),

                  SizedBox(height: 15.0,),

                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Status',
                      prefixIcon: Icon(Icons.info_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                    ),
                    value: selectedstatus,
                    items: status.map((String stat) {
                      return DropdownMenuItem<String>(
                        value: stat,
                        child: Text(stat),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedstatus = newValue;
                        _controller.status.text = newValue!;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select status';
                      }
                      return null;
                    },
                  ),
                  // FormInput(
                  //   controller: _controller.status ,
                  //   label: 'Max',
                  //   prefix: Icons.date_range,
                  //   validate: (value) {},
                  //   type: TextInputType.number,
                  // ),

                  SizedBox(height: 15.0,),
                  GetBuilder<JobPreferencesController>(
                    builder: (controller) {
                      if (controller.categories.isEmpty) {
                        return Center(child: CircularProgressIndicator());
                      }

                      return InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Job Category',
                          prefixIcon: Icon(Icons.category),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                        ),
                        child: Wrap(
                          spacing: 8.0,
                          runSpacing: 4.0,
                          children: controller.categories.map((Category category) {
                            final isSelected = controller.selectedCategory?.id == category.id;

                            return ChoiceChip(
                              label: Text(category.name),
                              selected: isSelected,
                              onSelected: (bool selected) {
                                controller.selectedCategory = selected ? category : null;
                                controller.update(); // لتحديث الـ UI
                              },
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),

                  // InputDecorator(decoration: InputDecoration(
                  //   labelText: 'Job Category',
                  //   prefixIcon: Icon(Icons.category),
                  //   border: OutlineInputBorder(
                  //     borderRadius: BorderRadius.circular(15.0),
                  //   ),
                  // ),
                  //   child: Wrap(
                  //     spacing: 8.0,
                  //     runSpacing: 4.0,
                  //     children: categories.map((Category category) {
                  //       final isSelected = _controller.selectedCategory?.id == category.id;
                  //
                  //       return ChoiceChip(
                  //         label: Text(category.name),
                  //         selected: isSelected,
                  //         onSelected: (bool selected) {
                  //           setState(() {
                  //             if (selected) {
                  //               selectedCategory.add(category.name);
                  //               _controller.selectedCategory = category;
                  //             } else {
                  //               selectedCategory.remove(category.name);
                  //               if (_controller.selectedCategory?.id == category.id) {
                  //                 _controller.selectedCategory = null;
                  //               }
                  //             }
                  //           });
                  //         },
                  //       );
                  //     }).toList(),
                  //   ),
                  // ),

                  // FormInput(
                  //   controller: _controller.category_name ,
                  //   label: 'Max',
                  //   prefix: Icons.date_range,
                  //   validate: (value) {},
                  //   type: TextInputType.number,
                  // ),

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
      if (Get.find<JobPreferencesController>().selectedCategory == null) {
        Get.snackbar('Error', 'Please select a job category',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

                        Get.find<JobPreferencesController>().postJob();

                       // Get.toNamed(AppRoute.skills);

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
                  SizedBox(height: 15.0,),


                ],

              ),
            ),

          ),

        ),

      ) ,
    );
  }
}