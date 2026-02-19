class UserStats {
  final int totalHikes;
  final double totalDistance;
  final int totalElevation;
  final int hikingDays;

  UserStats({
    required this.totalHikes,
    required this.totalDistance,
    required this.totalElevation,
    required this.hikingDays,
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      totalHikes: json['totalHikes'] ?? 0,
      totalDistance: (json['totalDistance'] ?? 0.0).toDouble(),
      totalElevation: json['totalElevation'] ?? 0,
      hikingDays: json['hikingDays'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalHikes': totalHikes,
      'totalDistance': totalDistance,
      'totalElevation': totalElevation,
      'hikingDays': hikingDays,
    };
  }
}

class Goal {
  final String title;
  final int current;
  final int target;

  Goal({
    required this.title,
    required this.current,
    required this.target,
  });

  double get progress => (current / target * 100).clamp(0, 100);

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      title: json['title'] ?? 'Goal',
      current: json['current'] ?? 0,
      target: json['target'] ?? 100,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'current': current,
      'target': target,
    };
  }
}

class RecentHike {
  final String name;
  final String date;
  final String distance;
  final String duration;
  final int elevation;
  final int photos;
  final List<String> partners;

  RecentHike({
    required this.name,
    required this.date,
    required this.distance,
    required this.duration,
    required this.elevation,
    required this.photos,
    required this.partners,
  });

  factory RecentHike.fromJson(Map<String, dynamic> json) {
    return RecentHike(
      name: json['name'] ?? 'Unknown Trail',
      date: json['date'] ?? 'Unknown',
      distance: json['distance'] ?? '0 km',
      duration: json['duration'] ?? '0h',
      elevation: json['elevation'] ?? 0,
      photos: json['photos'] ?? 0,
      partners: json['partners'] != null
          ? List<String>.from(json['partners'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'date': date,
      'distance': distance,
      'duration': duration,
      'elevation': elevation,
      'photos': photos,
      'partners': partners,
    };
  }
}

class Achievement {
  final String name;
  final String icon;
  final int level;
  final bool earned;

  Achievement({
    required this.name,
    required this.icon,
    required this.level,
    required this.earned,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      name: json['name'] ?? 'Achievement',
      icon: json['icon'] ?? 'star',
      level: json['level'] ?? 1,
      earned: json['earned'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'icon': icon,
      'level': level,
      'earned': earned,
    };
  }
}

class UserProfile {
  final String name;
  final String experience;
  final int level;
  final String location;
  final String memberSince;
  final String bio;
  final String avatar;
  final UserStats stats;
  final List<Goal> goals;
  final List<RecentHike> recentHikes;
  final List<Achievement> achievements;
  final String favoriteTrail;
  final int favoriteTrailVisits;
  final bool verified;

  UserProfile({
    required this.name,
    required this.experience,
    required this.level,
    required this.location,
    required this.memberSince,
    required this.bio,
    required this.avatar,
    required this.stats,
    required this.goals,
    required this.recentHikes,
    required this.achievements,
    required this.favoriteTrail,
    required this.favoriteTrailVisits,
    this.verified = false,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] ?? 'Unknown User',
      experience: json['experience'] ?? 'Beginner',
      level: json['level'] ?? 1,
      location: json['location'] ?? 'Unknown',
      memberSince: json['memberSince'] ?? '2024',
      bio: json['bio'] ?? 'Hiking enthusiast',
      avatar: json['avatar'] ?? 'U',
      stats: json['stats'] != null
          ? UserStats.fromJson(json['stats'])
          : UserStats(totalHikes: 0, totalDistance: 0, totalElevation: 0, hikingDays: 0),
      goals: json['goals'] != null
          ? (json['goals'] as List).map((g) => Goal.fromJson(g)).toList()
          : [],
      recentHikes: json['recentHikes'] != null
          ? (json['recentHikes'] as List).map((h) => RecentHike.fromJson(h)).toList()
          : [],
      achievements: json['achievements'] != null
          ? (json['achievements'] as List).map((a) => Achievement.fromJson(a)).toList()
          : [],
      favoriteTrail: json['favoriteTrail'] ?? 'None',
      favoriteTrailVisits: json['favoriteTrailVisits'] ?? 0,
      verified: json['verified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'experience': experience,
      'level': level,
      'location': location,
      'memberSince': memberSince,
      'bio': bio,
      'avatar': avatar,
      'stats': stats.toJson(),
      'goals': goals.map((g) => g.toJson()).toList(),
      'recentHikes': recentHikes.map((h) => h.toJson()).toList(),
      'achievements': achievements.map((a) => a.toJson()).toList(),
      'favoriteTrail': favoriteTrail,
      'favoriteTrailVisits': favoriteTrailVisits,
      'verified': verified,
    };
  }
}
