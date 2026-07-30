import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';

abstract class ProjectsRepository {
  List<ProjectEntity>getProjects();
}