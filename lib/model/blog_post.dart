class BlogPost {
  final int id;
  final String title;
  final String body;
  final int userId;
  final String? author;
  final List<String> images;

  BlogPost({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
    this.author,
    List<String>? images,
  }) : images = images ?? _generateSampleImages();

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      userId: json['userId'],
      author: json['author'] ?? 'User ${json['userId']}',
      images: json['images'] ?? _generateSampleImages(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
      'author': author,
      'images': images,
    };
  }

  static List<String> _generateSampleImages() {
    return [
      'https://picsum.photos/400/300?random=1',
      'https://picsum.photos/400/300?random=2',
      'https://picsum.photos/400/300?random=3',
    ];
  }
}