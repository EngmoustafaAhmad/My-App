import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';

class ProjectModel extends ProjectEntity {
  const ProjectModel({
    required super.title, 
    required super.description, 
    required super.image, 
    required super.githubUrl, required super.id, required super.code
    
  });
  factory ProjectModel.fromJson(Map<String,dynamic>json){
    return ProjectModel(
      title: json['title'], 
      description: json['description'], 
      image: json['image'], 
      githubUrl: json['githubUrl'], 
      id: json['id'], 
      code: json['code']
      );
  }
}