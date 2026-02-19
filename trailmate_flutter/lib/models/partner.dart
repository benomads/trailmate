class Partner {
  final int id;
  final String name;
  final int age;
  final String location;
  final double rating;
  final int hikeCount;
  final String experience;
  final List<String> interests;
  final List<String> upcomingHikes;
  final int compatibility;
  final String lastActive;
  final String bio;
  final String avatar;
  final bool verified;
  final int level;

  Partner({
    required this.id,
    required this.name,
    required this.age,
    required this.location,
    required this.rating,
    required this.hikeCount,
    required this.experience,
    required this.interests,
    required this.upcomingHikes,
    required this.compatibility,
    required this.lastActive,
    required this.bio,
    required this.avatar,
    this.verified = false,
    this.level = 1,
  });

  factory Partner.fromJson(Map<String, dynamic> json) {
    return Partner(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      age: json['age'] ?? 25,
      location: json['location'] ?? 'Unknown',
      rating: (json['rating'] ?? 4.5).toDouble(),
      hikeCount: json['hikeCount'] ?? json['sharedTrails'] ?? 0,
      experience: json['experience'] ?? 'Beginner',
      interests: json['interests'] != null
          ? List<String>.from(json['interests'])
          : [],
      upcomingHikes: json['upcomingHikes'] != null
          ? List<String>.from(json['upcomingHikes'])
          : [],
      compatibility: json['compatibility'] ?? 85,
      lastActive: json['lastActive'] ?? 'recently',
      bio: json['bio'] ?? 'Hiking enthusiast',
      avatar: json['avatar'] ?? 'U',
      verified: json['verified'] ?? false,
      level: json['level'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'location': location,
      'rating': rating,
      'hikeCount': hikeCount,
      'experience': experience,
      'interests': interests,
      'upcomingHikes': upcomingHikes,
      'compatibility': compatibility,
      'lastActive': lastActive,
      'bio': bio,
      'avatar': avatar,
    };
  }
}
