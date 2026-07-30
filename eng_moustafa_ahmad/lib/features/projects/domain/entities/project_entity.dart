class ProjectEntity {
  final int? id;
  final String title;
  final String description;
  final String image;
  final String githubUrl;
  final String code;
  const ProjectEntity({
    required this.title,
    required this.description,
    required this.image,
    required this.githubUrl,  
    this.id, required this.code,
  });
}