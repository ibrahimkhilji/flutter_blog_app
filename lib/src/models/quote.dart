import 'dart:convert';

class Quote {
  final int id;
  final String quote;
  final String author;
  bool isFavorite;

  Quote({
    required this.id,
    required this.quote,
    required this.author,
    this.isFavorite = false,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(id: json['id'], quote: json['quote'], author: json['author']);
  }

  // For saving to shared_preferences
  Map<String, dynamic> toMap() {
    return {'id': id, 'quote': quote, 'author': author};
  }

  factory Quote.fromMap(Map<String, dynamic> map) {
    return Quote.fromJson(map);
  }

  String toJson() => json.encode(toMap());

  factory Quote.fromJsonString(String source) =>
      Quote.fromMap(json.decode(source));
}
