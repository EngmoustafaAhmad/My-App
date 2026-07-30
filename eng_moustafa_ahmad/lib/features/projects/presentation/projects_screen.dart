import 'package:eng_moustafa_ahmad/app/app_scaffold.dart';
import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
import 'package:eng_moustafa_ahmad/features/projects/data/datasources/projects_local_data_source.dart';
import 'package:eng_moustafa_ahmad/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
import 'package:eng_moustafa_ahmad/features/projects/presentation/cubit/project_cubit.dart';
import 'package:eng_moustafa_ahmad/features/projects/presentation/widgets/project_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  late ProjectsRepositoryImpl repository;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    repository =
        ProjectsRepositoryImpl(ProjectsLocalDataSourceImpl());
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProjectsCubit(repository)..loadProjects(),
      child: AppScaffold(
        sideMenu: sider(),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100.0),
              child: Row(
                children: [
                  const CustomeText(
                    text: "Projects",
                    type: TextType.medium,
                    ),
                  Gap(20),
                  Expanded(child: _searchBar()),
                ],
              ),
            ),
            const Gap(20),
            _projectsList(),
          ],
        ),
      ),
    );
  }

  // ================= Search Bar =================

  Widget _searchBar() {
    return TextField(
      controller: searchController,
      //style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "Search projects...",
        prefixIcon: const Icon(Icons.search, color: Colors.grey),
        filled: true,
        //fillColor: Colors.black,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.deepPurple,width: 1)
        ) ,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.deepPurpleAccent,width: 2)
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey)
        )
      ),
      onChanged: (_) {
        setState(() {
          
        });
      },
    );
  }

  // ================= Projects List =================



Widget _projectsList() {
  return BlocBuilder<ProjectsCubit, List<ProjectEntity>>(
    builder: (context, projects) {
      final filteredProjects = searchController.text.isEmpty
          ? projects
          : projects
              .where((project) => project.title
                  .toLowerCase()
                  .startsWith(searchController.text.toLowerCase()))
              .toList();

      if (filteredProjects.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(40),
          child: Center(
            child: Text('No projects found'),
          ),
        );
      }

      return Column(
        children: filteredProjects.map((project) {
          return Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 100, vertical: 8),
            child: ProjectCard(
              key: ValueKey(project.title),
              project: project,
            ),
          );
        }).toList(),
      );
    },
  );
}







  // Widget _projectsList() {
  //   return BlocBuilder<ProjectsCubit, List<ProjectEntity>>(
  //     builder: (context, projects) {
  //       final filteredProjects = searchController.text.isEmpty
  //           ? projects
  //           : projects
  //               .where((project) => project.title
  //                   .toLowerCase()
  //                   .startsWith(searchController.text.toLowerCase()))
  //               .toList();
    
  //       if (filteredProjects.isEmpty) {
  //         return const Center(
  //           child: Text(
  //             'No projects found',
  //             style: TextStyle(color: Colors.white),
  //           ),
  //         );
  //       }
    
  //       return ListView.builder(
  //         itemCount: filteredProjects.length,
  //         itemBuilder: (context, index) {
  //           return Padding(
  //             padding:
  //                 const EdgeInsets.symmetric(horizontal: 100, vertical: 8),
  //             child: ProjectCard(
  //               key: ValueKey(filteredProjects[index].title),
  //               project: filteredProjects[index],
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }



}