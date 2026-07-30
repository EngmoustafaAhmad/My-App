import 'package:eng_moustafa_ahmad/features/projects/data/datasources/projects_local_data_source.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/repositories/projects_repository.dart';

// class ProjectsRepositoryImpl implements ProjectsRepository{
//   final ProjectsLocalDataSource localDataSource;

//   ProjectsRepositoryImpl(this.localDataSource);

//   @override
//   List<ProjectEntity> getProjects(){
//     return localDataSource.getProjects();
//   }
// }

class ProjectsRepositoryImpl implements ProjectsRepository {
  final ProjectsLocalDataSource localDataSource;

  ProjectsRepositoryImpl(this.localDataSource);

  @override
  List<ProjectEntity> getProjects() {
    // جلب البيانات من الـ data source
    return localDataSource.getProjects();
  }
}