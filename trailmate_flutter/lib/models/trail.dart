class TrailWaypoint {
  final double latitude;
  final double longitude;

  TrailWaypoint({required this.latitude, required this.longitude});

  factory TrailWaypoint.fromJson(Map<String, dynamic> json) {
    return TrailWaypoint(
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
    );
  }
}

class Trail {
  final int id;
  final String name;
  final String location;
  final String difficulty;
  final String distance;
  final String duration;
  final double rating;
  final int participants;
  final String description;
  final List<String> tags;
  final String aiRecommendation;
  final String imageUrl;
  final double? latitude;
  final double? longitude;
  final List<TrailWaypoint> waypoints;

  Trail({
    required this.id,
    required this.name,
    required this.location,
    required this.difficulty,
    required this.distance,
    required this.duration,
    required this.rating,
    required this.participants,
    required this.description,
    required this.tags,
    required this.aiRecommendation,
    required this.imageUrl,
    this.latitude,
    this.longitude,
    this.waypoints = const [],
  });

  factory Trail.fromJson(Map<String, dynamic> json) {
    return Trail(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown Trail',
      location: json['location'] ?? 'Unknown',
      difficulty: json['difficulty'] ?? 'Moderate',
      distance: json['distance']?.toString() ?? '0',
      duration: json['duration'] ?? '1-2 hours',
      rating: (json['rating'] ?? 4.0).toDouble(),
      participants: json['participants'] ?? 0,
      description: json['description'] ?? 'A beautiful hiking trail',
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
      aiRecommendation: json['aiRecommendation'] ?? 'Great trail for your level!',
      imageUrl: json['imageUrl'] ?? 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      waypoints: json['waypoints'] != null
          ? (json['waypoints'] as List)
              .map((w) => TrailWaypoint.fromJson(w as Map<String, dynamic>))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'difficulty': difficulty,
      'distance': distance,
      'duration': duration,
      'rating': rating,
      'participants': participants,
      'description': description,
      'tags': tags,
      'aiRecommendation': aiRecommendation,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
