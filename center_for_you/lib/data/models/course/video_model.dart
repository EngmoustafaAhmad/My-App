class VideoModel {
  final String id;
  final String title;
  final String url;
  final int order;
  final int durationSeconds;

  VideoModel({
    required this.id,
    required this.title,
    required this.url,
    required this.order,
    required this.durationSeconds,
  });
}
