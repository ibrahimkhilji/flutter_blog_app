import 'dart:convert';

class Post {
  final int id;
  final String title;
  final String body;
  final int userId;
  final List<String> tags;
  final int reactions;
  bool isFavorite;

  Post({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
    required this.tags,
    required this.reactions,
    this.isFavorite = false,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    // BUG FIX: Handle 'reactions' being an int or a Map
    int reactionCount = 0;
    if (json['reactions'] is int) {
      reactionCount = json['reactions'];
    } else if (json['reactions'] is Map) {
      // Assuming the map has a 'likes' key, or just default to 0
      reactionCount = (json['reactions'] as Map)['likes'] ?? 0;
    }

    return Post(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      userId: json['userId'],
      tags: List<String>.from(json['tags']),
      reactions: reactionCount,
    );
  }

  // For saving to shared_preferences
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'userId': userId,
      'tags': tags,
      'reactions': reactions,
    };
  }

  factory Post.fromMap(Map<String, dynamic> map) {
    return Post.fromJson(map);
  }

  String toJson() => json.encode(toMap());

  factory Post.fromJsonString(String source) =>
      Post.fromMap(json.decode(source));

  Post copyWith({int? id, String? title, String? body}) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      userId: userId,
      tags: tags,
      reactions: reactions,
      isFavorite: isFavorite,
    );
  }
}
