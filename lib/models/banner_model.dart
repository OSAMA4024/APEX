class BannerModel {
  final String id;
  final String title;
  final String description;
  final String image;
  final String actionLink;
  final String actionType;
  final int duration;

  const BannerModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.actionLink,
    required this.actionType,
    required this.duration,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    final rawDuration = json['duration'];

    return BannerModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
      actionLink: (json['actionLink'] ?? '').toString(),
      actionType: (json['actionType'] ?? '').toString(),
      duration: rawDuration is num ? rawDuration.toInt().clamp(1, 120) : 5,
    );
  }

  bool get hasValidImage => image.isNotEmpty;
  bool get canOpenExternalLink =>
      actionType.toLowerCase() == 'external_url' && actionLink.isNotEmpty;
}
