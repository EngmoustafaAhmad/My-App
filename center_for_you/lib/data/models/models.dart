

class StageModel {
  final String id;
  final String title;
  final String subtitle;
  final String icon; // asset or emoji
  StageModel({required this.id, required this.title, required this.subtitle, required this.icon});
}

class Post {
  final String id;
  final String title;
  final String content;
  final String? image;
  final DateTime date;
  Post({required this.id, required this.title, required this.content, this.image, required this.date});
}

class CenterInfo {
  final String name;
  final String location;
  final int teachersCount;
  final List<String> highlights;
  CenterInfo({required this.name, required this.location, required this.teachersCount, required this.highlights});
}
