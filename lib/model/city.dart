class City {
  final String id;
  final String name;
  final String description;
  final String imageUrl;

  City({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  factory City.fromMap(String id, Map<String, dynamic> m) {
    return City(
      id: id,
      name: m['name'] ?? '',
      description: m['description'] ?? '',
      imageUrl: m['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}
