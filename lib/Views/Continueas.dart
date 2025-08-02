import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jobmoduleapp/Routes/AppRoute.dart';


void main() {
  runApp(const MaterialApp(home: UserTypeSelection()));
}

class UserTypeSelection extends StatefulWidget {
  const UserTypeSelection({Key? key}) : super(key: key);

  @override
  State<UserTypeSelection> createState() => _UserTypeSelectionState();
}

class _UserTypeSelectionState extends State<UserTypeSelection> {
  String selectedType = "Job Seeker";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Continue as",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto'),
              ),
              const SizedBox(height: 10),
              const Text(
                "To continue to the next page,\nplease select which one you are",
                style: TextStyle(
                    fontSize: 16,
                fontFamily: 'Roboto',
                    ),
              ),
              const SizedBox(height: 30),
              optionCard(
                icon: Icons.person_outline,
                title: "Job Seeker",
                subtitle: "Find your dream job and build your career",
              ),
              const SizedBox(height: 15),
              optionCard(
                icon: Icons.storage_outlined,
                title: "Company",
                subtitle: "Recruit great employees quickly and easily",
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1C2340),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Get.toNamed(AppRoute.register, arguments: selectedType);
                },
                child: const Text("Continue",
                  style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontFamily: 'Roboto',),
              ),),
            ],
          ),
        ),
      ),
    );
  }

  Widget optionCard(
      {required IconData icon,
        required String title,
        required String subtitle}) {
    bool isSelected = selectedType == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
         color: isSelected ? Colors.grey.shade50 : Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 36, color: isSelected ? Colors.purple : Colors.black),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto',
                      )),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Roboto',
                          color: Colors.grey[700])),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }
}

