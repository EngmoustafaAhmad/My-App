import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/repositories/projects_repository.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/usecases/get_projects_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// class ProjectCubit extends Cubit<List<ProjectEntity>>{
//   final GetProjectsUsecase getProjects;

//   ProjectCubit(this.getProjects):super([]);

//   void loadProjects(){
//     emit(getProjects());
//   }
// }


class ProjectsCubit extends Cubit<List<ProjectEntity>> {
  final ProjectsRepository repository;

  ProjectsCubit(this.repository) : super([]); // البداية بقائمة فارغة

  void loadProjects() {
    final projects = repository.getProjects();
    emit(projects);
  }
}
