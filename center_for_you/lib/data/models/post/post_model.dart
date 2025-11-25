class PostModel {
  final String id;
  final String title;
  final String content;
  final String? imageUrl;
  final DateTime date;

  PostModel({
    required this.id,
    required this.title,
    required this.content,
    this.imageUrl,
    required this.date,
  });
}
