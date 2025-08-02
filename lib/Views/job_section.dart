
import 'package:flutter/material.dart';
import '../Models/Jobs.dart';

class JobSection extends StatelessWidget {
  final String title;
  final VoidCallback onViewAll;
  final List<Job> jobs;
  final Widget Function(Job) itemBuilder;
  final bool isHorizontal;

  const JobSection({
    super.key,
    required this.title,
    required this.onViewAll,
    required this.jobs,
    required this.itemBuilder,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //  Title + View All
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: onViewAll,
              child: const Text("View all"),
            ),
          ],
        ),

        const SizedBox(height: 8),

        //  Job Cards List
        if (isHorizontal)
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: jobs.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => SizedBox(width: 250, child: itemBuilder(jobs[index])),
            ),
          )
        else
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: jobs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => itemBuilder(jobs[index]),
          ),
      ],
    );
  }
}
















//
// import 'package:flutter/material.dart';
// import '../models/Jobs.dart';
//
// class JobSection extends StatelessWidget {
//   final String title;
//   final VoidCallback onViewAll;
//   final List<Job> jobs;
//   final Widget Function(Job job) itemBuilder;
//   final bool isHorizontal;
//
//   const JobSection({
//     super.key,
//     required this.title,
//     required this.onViewAll,
//     required this.jobs,
//     required this.itemBuilder,
//     this.isHorizontal = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     if (jobs.isEmpty) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildHeader(),
//           const SizedBox(height: 8),
//           const Center(child: CircularProgressIndicator()),
//         ],
//       );
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildHeader(),
//         const SizedBox(height: 8),
//         isHorizontal
//             ? SizedBox(
//           height: 180,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             itemCount: jobs.length,
//             separatorBuilder: (_, __) => const SizedBox(width: 12),
//             itemBuilder: (_, index) => itemBuilder(jobs[index]),
//           ),
//         )
//             : ListView.separated(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: jobs.length,
//           separatorBuilder: (_, __) => const SizedBox(height: 12),
//           itemBuilder: (_, index) => itemBuilder(jobs[index]),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildHeader() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//         TextButton(onPressed: onViewAll, child: const Text("View all")),
//       ],
//     );
//   }
// }
