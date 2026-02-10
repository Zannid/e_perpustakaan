class LatestBook {
  final String id;
  final String title;
  final String author;
  final String image;
  final String description;

  LatestBook({
    required this.id,
    required this.title,
    required this.author,
    required this.image,
    required this.description,
  });

  factory LatestBook.fromJson(Map<String, dynamic> json) {
    return LatestBook(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'image': image,
      'description': description,
    };
  }
}
