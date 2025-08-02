
import 'package:flutter/material.dart';
import '../Models/Jobs.dart';

class JobCardRecentlyAdded extends StatelessWidget {
  final Job jobc;
  final Color? backgroundColor;

  const JobCardRecentlyAdded({
    super.key,
    required this.jobc,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(Icons.new_releases, color: Colors.blue),
        title: Text(
          jobc.title ?? 'No Title',
          style: TextStyle(color: backgroundColor != null ? Colors.white : Colors.black),
        ),
        subtitle: Text(
          jobc.company ?? 'No Company',
          style: TextStyle(color: backgroundColor != null ? Colors.white70 : Colors.grey),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: backgroundColor != null ? Colors.white : Colors.black),
      ),
    );
  }
}
















//
// import 'package:flutter/material.dart';
// import '../../models/Jobs.dart';
//
// class JobCardRecentlyAdded extends StatelessWidget {
//   final Job job;
//   final Color? backgroundColor;
//   const JobCardRecentlyAdded({super.key, required this.job, this.backgroundColor});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: backgroundColor ?? Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(job.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
//           const SizedBox(height: 4),
//           Text(job.company, style: const TextStyle(color: Colors.black54)),
//         ],
//       ),
//     );
//   }
// }
