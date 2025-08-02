import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/PreviewJobController.dart';
import '../Models/Jobs.dart';
import '../Routes/AppRoute.dart';

class PreviewJob extends StatefulWidget {
  @override
  State<PreviewJob> createState() => _PreviewJobState();
}

class _PreviewJobState extends State<PreviewJob> {
  final controller = Get.put(PreviewJobController());

 // late PreviewJobController controller;
  //Job? job;
 // int? jobId;
 // bool isLoading = true;
  @override
  void initState() {
    super.initState();
    // controller = PreviewJobController();
  }



  @override
  Widget build(BuildContext context) {
    final job = controller.job;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.arrow_back, size: 24),
                  const SizedBox(width: 10),
                  const Text(
                    "Post a Job",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      Get.back(); // يرجع للي قبله
                    },
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 30),
              const Center(
                child: Text(
                  "Your Job Posting is ready!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 30),
              GetBuilder<PreviewJobController>(
          builder: (controller)
    {
    if (job == null) {
    return const Center(child: CircularProgressIndicator());
    }

    return Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.teal.shade200,
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   Text(job!.title,
                      style: const TextStyle(
                       fontSize: 18,
                      fontWeight: FontWeight.bold,
                     ),
                   ),
                    const SizedBox(height: 20),
                   //jobDetailRow(Icons.alternate_email, "Company", job!.company),
                   jobDetailRow(Icons.location_on_outlined, "Job Location", job!.location),
                   jobDetailRow(Icons.person_outline, "Salary", job!.salary_range?.toString() ?? "Not specified",),
                  jobDetailRow(Icons.assignment_outlined, "Contract Type", job!.contractType ?? "Not specified"),
                   jobDetailRow(Icons.access_time_outlined, "Job Type", job!.job_type ?? "Not specified"),
                  ],
                ),
              );
          }),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed(AppRoute.jobhome);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1C2340),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  "Post",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget jobDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Text(value),
        ],
      ),
    );
  }
}
