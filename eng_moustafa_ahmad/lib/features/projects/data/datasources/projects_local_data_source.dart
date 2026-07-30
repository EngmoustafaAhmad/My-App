import 'package:eng_moustafa_ahmad/core/constants/app_assets.dart';

import '../models/project_model.dart';

abstract class ProjectsLocalDataSource {
  List<ProjectModel> getProjects();
}

class ProjectsLocalDataSourceImpl implements ProjectsLocalDataSource {
  @override
  List<ProjectModel> getProjects() {
    return const [
      ProjectModel(
        id: 1,
        title: "Ecommerce",
        description: "Shopping app for electronic devices",
        image: AppAssets.eccommerceProject,
        githubUrl: "https://github.com/EngmoustafaAhmad", 
        code: '',
      ),
      ProjectModel(
        id: 2,
        title: "Emergency App",
        description: "Emergency help & alerts",
        image: AppAssets.emergencyProject,
        githubUrl: "https://github.com/EngmoustafaAhmad", 
        code: '',
      ),
      ProjectModel(
        id: 3,
        title: "Cafe App",
        description: "drinks cafe & tea",
        image: AppAssets.cafeProject,
        githubUrl: "https://github.com/EngmoustafaAhmad", 
        code: '',
        
      ),
      ProjectModel(
        id: 4,
        title: "Fitness",
        description: "Workout & health app",
        image: AppAssets.fitnessProject,
        githubUrl: "https://github.com/EngmoustafaAhmad",
         code: '',
      ),
      ProjectModel(
        id: 5,
        title: "CarBought",
        description: "Car buying platform",
        image: AppAssets.carboughtProject,
        githubUrl: "https://github.com/EngmoustafaAhmad", 
        code: '',
      ),
      ProjectModel(
        id: 6,
        title: "Courses",
        description: "Online courses platform",
        image: AppAssets.coursesProject,
        githubUrl: "https://github.com/EngmoustafaAhmad", 
        code: '',
      ),
    ];
  }
}