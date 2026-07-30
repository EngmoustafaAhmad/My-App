import 'package:eng_moustafa_ahmad/features/projects/presentation/project_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import '../../domain/entities/project_entity.dart';

class ProjectCard extends StatelessWidget {
  final ProjectEntity project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context)=>ProjectDetailsScreen(project: project))),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Row(
                children: [
                  // Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      project.image,
                      width: 130,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Gap(12),
      
                  // Text
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Gap(6),
                        Text(
                          project.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      
              const Gap(14),
      
              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade400,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        // TODO: Navigate to details page
                      },
                      child: const Text("View Details"),
                    ),
                  ),
                  const Gap(10),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      // TODO: Open GitHub link
                    },
                    icon: const Icon(Icons.code),
                    label: const Text("GitHub"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}









































// import 'package:eng_moustafa_ahmad/features/home/presentation/home_screen.dart';
// import 'package:eng_moustafa_ahmad/features/projects/data/models/project_model.dart';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';



// /// Widget
// class ProjectCard extends StatelessWidget {
//    ProjectCard({super.key, required this.myProjects});
//    final List<Item> myProjects;

//   /// Function to open URL
//   Future<void> _launchURL(String url) async {
//   final uri = Uri.parse(url);
//   if (await canLaunchUrl(uri)) {
//     await launchUrl(uri, mode: LaunchMode.externalApplication);
//   }
// }

  

//   /// Function that builds one project card
//   Widget buildProjectCard(Item project, BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//       child: Card(
        
//         child: Padding(
//           padding: const EdgeInsets.all(14.0),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   /// project image
//                   Container(
//                     height: 100,
//                     width: 140,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Image.asset(project.imageUrl!, fit: BoxFit.fill),
//                   ),
//                   const SizedBox(width: 10),
      
//                   /// title + paragraph
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Text(project.title ?? "",
//                             style: const TextStyle(
//                                 fontSize: 18, fontWeight: FontWeight.bold)),
//                         const SizedBox(height: 5),
//                         Text(project.paragraph ?? ""),
//                         Container(
//                           width: double.infinity,
//                           margin: EdgeInsets.only(top: 5),
//                           child: ElevatedButton(
//                             style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300],
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(4)),
//                             ),
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (_) => const HomeScreen(), // صفحة التفاصيل
//                                 ),
//                               );
//                             },
//                             child: const Text("View Details"),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//               const SizedBox(height: 10),
      
//               /// Buttons Row
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.black,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(4)),
//                       ),
//                       onPressed: () {
//                         _launchURL(project.githubUrl!);
//                       },
//                       child: const Text("View on GitHub"),
//                     ),
//                   ),
      
                  
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// main build
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: myProjects.length,
//       itemBuilder: (context, index) {
//         return buildProjectCard(myProjects[index], context);
//       },
//     );
//   }
// }
