class Attraction {
  final String id;
  final String cityId;
  final String name;
  final String description;
  final String imageUrl;
  final double lat;
  final double lng;
  final double rating;
  final String contact;
  final String openingHours;

  Attraction({
    required this.id,
    required this.cityId,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.lat,
    required this.lng,
    required this.rating,
    required this.contact,
    required this.openingHours,
  });

  factory Attraction.fromMap(String id, Map<String, dynamic> m) {
    return Attraction(
      id: id,
      cityId: m['cityId'] ?? '',
      name: m['name'] ?? '',
      description: m['description'] ?? '',
      imageUrl: m['imageUrl'] ?? '',
      lat: (m['lat'] ?? 0).toDouble(),
      lng: (m['lng'] ?? 0).toDouble(),
      rating: (m['rating'] ?? 0).toDouble(),
      contact: m['contact'] ?? '',
      openingHours: m['openingHours'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cityId': cityId,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'lat': lat,
      'lng': lng,
      'rating': rating,
      'contact': contact,
      'openingHours': openingHours,
    };
  }
}