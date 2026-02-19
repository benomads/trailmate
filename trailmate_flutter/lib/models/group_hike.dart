class GroupHike {
  final int id;
  final String title;
  final String date;
  final int spotsAvailable;
  final String organizer;
  final String organizerAvatar;
  final double organizerRating;
  final String difficulty;
  final String location;

  GroupHike({
    required this.id,
    required this.title,
    required this.date,
    required this.spotsAvailable,
    required this.organizer,
    required this.organizerAvatar,
    required this.organizerRating,
    required this.difficulty,
    required this.location,
  });

  factory GroupHike.fromJson(Map<String, dynamic> json) {
    // Calculate spots available from max - current
    final maxParticipants = json['maxParticipants'] ?? 10;
    final currentParticipants = json['currentParticipants'] ?? 0;
    final spots = json['spotsAvailable'] ?? (maxParticipants - currentParticipants);

    // Get organizer name from nested object or direct field
    String organizerName = 'Unknown';
    if (json['organizer'] is Map) {
      organizerName = json['organizer']['name'] ?? 'Unknown';
    } else if (json['organizer'] is String) {
      organizerName = json['organizer'];
    }

    return GroupHike(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Untitled Hike',
      date: json['date']?.toString() ?? 'TBD',
      spotsAvailable: spots,
      organizer: organizerName,
      organizerAvatar: json['organizerAvatar'] ?? 'O',
      organizerRating: (json['organizerRating'] ?? 4.5).toDouble(),
      difficulty: json['difficulty'] ?? 'Moderate',
      location: json['location'] ?? json['trailName'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'date': date,
      'spotsAvailable': spotsAvailable,
      'organizer': organizer,
      'organizerAvatar': organizerAvatar,
      'organizerRating': organizerRating,
      'difficulty': difficulty,
      'location': location,
    };
  }
}
