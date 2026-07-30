import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/repositories/projects_repository.dart';

class GetProjectsUsecase {
 final ProjectsRepository repository;

  GetProjectsUsecase(this.repository);
 
 List<ProjectEntity>call(){
  return repository.getProjects();
 }
}