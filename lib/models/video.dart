class Video {
  final String id;
  final String title;
  final String slug;
  final String description;
  final String embedUrl;
  final String thumbnailUrl;
  final String duration;
  final int views;
  final int likesCount;
  final bool isShort;
  final String? categoryName;
  final String? categorySlug;
  final String? creatorUsername;
  final String? creatorDisplayName;
  final bool creatorVerified;
  final DateTime publishedAt;

  const Video({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.embedUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.views,
    required this.likesCount,
    required this.isShort,
    this.categoryName,
    this.categorySlug,
    this.creatorUsername,
    this.creatorDisplayName,
    this.creatorVerified = false,
    required this.publishedAt,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    final creator = json['creator'] as Map<String, dynamic>?;
    final category = json['category'] as Map<String, dynamic>?;
    return Video(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
      description: json['description'] as String? ?? '',
      embedUrl: json['embedUrl'] as String? ?? '',
      thumbnailUrl: json['thumbnailUrl'] as String? ?? json['thumbnail'] as String? ?? '',
      duration: json['duration']?.toString() ?? '',
      views: (json['views'] as num?)?.toInt() ?? 0,
      likesCount: (json['likesCount'] as num?)?.toInt() ?? (json['likes'] as num?)?.toInt() ?? 0,
      isShort: json['isShort'] as bool? ?? false,
      categoryName: category?['name'] as String? ?? json['categoryName'] as String?,
      categorySlug: category?['slug'] as String? ?? json['categorySlug'] as String?,
      creatorUsername: creator?['username'] as String? ?? json['creatorUsername'] as String?,
      creatorDisplayName: creator?['displayName'] as String? ?? json['creatorDisplayName'] as String?,
      creatorVerified: creator?['verified'] as bool? ?? false,
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}

class VideoListResponse {
  final List<Video> videos;
  final int total;
  final int page;
  final int totalPages;

  const VideoListResponse({
    required this.videos,
    required this.total,
    required this.page,
    required this.totalPages,
  });

  factory VideoListResponse.fromJson(Map<String, dynamic> json) {
    final rawVideos = json['videos'] as List<dynamic>? ?? json['results'] as List<dynamic>? ?? [];
    return VideoListResponse(
      videos: rawVideos
          .map((e) => Video.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt() ?? rawVideos.length,
      page: (json['page'] as num?)?.toInt() ?? 1,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
    );
  }
}
