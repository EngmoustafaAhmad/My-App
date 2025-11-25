class Course {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final List<String> videos; // روابط فيديوهات الكورس
  final List<String> students; // UIDs الطلاب المسجلين في الكورس

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videos,
    required this.students, required String subtitle, required String thumbnail,
  });

  // من Firestore → Model
  factory Course.fromMap(Map<String, dynamic> map, String id) {
  return Course(
    id: id,
    title: map['title'] ?? '',
    subtitle: map['subtitle'] ?? '',
    description: map['description'] ?? '',
    thumbnailUrl: map['thumbnailUrl'] ?? '',
    videos: List<String>.from(map['videos'] ?? []),
    students: List<String>.from(map['students'] ?? []), 
    thumbnail: '',
  );
}


  // من Model → Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'videos': videos,
      'students': students,
    };
  }
}
