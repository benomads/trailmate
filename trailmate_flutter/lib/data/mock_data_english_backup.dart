import '../models/trail.dart';
import '../models/partner.dart';
import '../models/product.dart';
import '../models/user.dart';
import '../models/group_hike.dart';

class MockData {
  static final List<Trail> trails = [
    Trail(
      id: 1,
      name: "Blue Ridge Mountain Trail",
      location: "Virginia, USA",
      difficulty: "Moderate",
      distance: "8.5 km",
      duration: "3-4 hours",
      rating: 4.8,
      participants: 24,
      description:
          "Scenic mountain trail with breathtaking views and wildlife spotting opportunities.",
      tags: ["Mountain Views", "Wildlife", "Photography"],
      aiRecommendation:
          "Perfect for your intermediate hiking level and photography interests!",
      imageUrl:
          "https://images.unsplash.com/photo-1686644639739-9e22b9d49b1f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb3VudGFpbiUyMGhpa2luZyUyMHRyYWlsJTIwbmF0dXJlfGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Trail(
      id: 2,
      name: "Emerald Lake Circuit",
      location: "Colorado, USA",
      difficulty: "Easy",
      distance: "5.2 km",
      duration: "2-3 hours",
      rating: 4.6,
      participants: 18,
      description:
          "Family-friendly trail around a beautiful alpine lake with picnic spots.",
      tags: ["Lake Views", "Family Friendly", "Picnic"],
      aiRecommendation: "Great for beginners and offers excellent fishing spots!",
      imageUrl:
          "https://images.unsplash.com/photo-1501785888041-af3ef285b470?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHw1fHxsYWtlJTIwaGlraW5nfGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Trail(
      id: 3,
      name: "Summit Peak Challenge",
      location: "Montana, USA",
      difficulty: "Hard",
      distance: "12.8 km",
      duration: "6-8 hours",
      rating: 4.9,
      participants: 8,
      description:
          "Challenging summit hike with technical sections and rewarding panoramic views.",
      tags: ["Summit", "Challenge", "Panoramic Views"],
      aiRecommendation:
          "Advanced trail recommended for experienced hikers seeking adventure!",
      imageUrl:
          "https://images.unsplash.com/photo-1464207687429-7505649dae38?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwzfHxtb3VudGFpbiUyMHN1bW1pdHxlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
  ];

  static final List<Partner> partners = [
    Partner(
      id: 1,
      name: "Sarah Johnson",
      age: 28,
      location: "Denver, CO",
      rating: 4.9,
      hikeCount: 47,
      experience: "Advanced",
      interests: ["Mountain Hiking", "Photography", "Wildlife"],
      upcomingHikes: ["Mount Elbert", "Maroon Bells"],
      compatibility: 95,
      lastActive: "2 hours ago",
      bio:
          "Passionate about mountain photography and conservation. Love challenging trails!",
      avatar: "SJ",
    ),
    Partner(
      id: 2,
      name: "Mike Chen",
      age: 32,
      location: "Seattle, WA",
      rating: 4.8,
      hikeCount: 63,
      experience: "Intermediate",
      interests: ["Backpacking", "Camping", "Trail Running"],
      upcomingHikes: ["Mount Rainier Loop"],
      compatibility: 90,
      lastActive: "1 day ago",
      bio: "Weekend warrior looking for hiking buddies for Pacific Northwest trails.",
      avatar: "MC",
    ),
    Partner(
      id: 3,
      name: "Emily Rodriguez",
      age: 25,
      location: "Boulder, CO",
      rating: 4.7,
      hikeCount: 29,
      experience: "Beginner",
      interests: ["Nature Photography", "Bird Watching", "Easy Trails"],
      upcomingHikes: ["Chautauqua Trail"],
      compatibility: 85,
      lastActive: "Active now",
      bio:
          "New to hiking but eager to explore! Looking for patient partners for easy trails.",
      avatar: "ER",
    ),
  ];

  static final List<GroupHike> groupHikes = [
    GroupHike(
      id: 1,
      title: "Weekend Warriors - Mount Elbert",
      date: "Nov 2-3, 2024",
      spotsAvailable: 3,
      organizer: "Sarah Johnson",
      organizerAvatar: "SJ",
      organizerRating: 4.9,
      difficulty: "Hard",
      location: "Colorado",
    ),
    GroupHike(
      id: 2,
      title: "Sunrise Hike - Garden of the Gods",
      date: "Oct 28, 2024",
      spotsAvailable: 5,
      organizer: "Mike Chen",
      organizerAvatar: "MC",
      organizerRating: 4.8,
      difficulty: "Easy",
      location: "Colorado Springs",
    ),
  ];

  static final List<Product> products = [
    Product(
      id: 1,
      name: "Summit Pro Backpack 40L",
      brand: "Mountain Gear",
      price: 159.99,
      originalPrice: 199.99,
      rating: 4.8,
      reviews: 124,
      category: "Backpacks",
      condition: "New",
      features: ["Waterproof", "Lightweight", "Ergonomic"],
      seller: Seller(
        name: "Mountain Gear Co.",
        type: "Shop",
        location: "Denver, CO",
        rating: 4.9,
      ),
      aiRecommendation:
          "Perfect size for your day hikes and weekend adventures!",
      imageUrl:
          "https://images.unsplash.com/photo-1622260614927-2cd828a0ed69?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxoaWtpbmclMjBiYWNrcGFja3xlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Product(
      id: 2,
      name: "TrailRunner Pro Hiking Boots",
      brand: "OutdoorX",
      price: 189.99,
      originalPrice: 249.99,
      rating: 4.9,
      reviews: 89,
      category: "Footwear",
      condition: "New",
      features: ["Waterproof", "Ankle Support", "Vibram Sole"],
      seller: Seller(
        name: "Outdoor Specialists",
        type: "Shop",
        location: "Boulder, CO",
        rating: 4.8,
      ),
      aiRecommendation:
          "Excellent ankle support for mountain trails you enjoy!",
      imageUrl:
          "https://images.unsplash.com/photo-1542834281-0de3e5c4e93f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwyfHxoaWtpbmclMjBib290c3xlbnwxfHx8fDE3NTkyMDUwNzN8MA&ixlib=rb-4.1.0&q=80&w=1080",
    ),
    Product(
      id: 3,
      name: "All-Weather Hiking Jacket",
      brand: "Alpine",
      price: 129.99,
      originalPrice: null,
      rating: 4.7,
      reviews: 56,
      category: "Clothing",
      condition: "Like New",
      features: ["Breathable", "Waterproof", "Packable"],
      seller: Seller(
        name: "John Smith",
        type: "Individual",
        location: "Seattle, WA",
        rating: 4.9,
      ),
      aiRecommendation:
          "Great for unpredictable mountain weather conditions!",
      imageUrl:
          "https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxvdXRkb29yJTIwamFja2V0fGVufDF8fHx8MTc1OTIwNTA3M3ww&ixlib=rb-4.1.0&q=80&w=1080",
    ),
  ];

  static final UserProfile userProfile = UserProfile(
    name: "Jane Doe",
    experience: "Intermediate Hiker",
    level: 12,
    location: "Denver, Colorado",
    memberSince: "Jan 2022",
    bio:
        "Mountain enthusiast and photography lover. Always looking for new trails to explore!",
    avatar: "JD",
    stats: UserStats(
      totalHikes: 47,
      totalDistance: 342.5,
      totalElevation: 25680,
      hikingDays: 89,
    ),
    goals: [
      Goal(title: "Hike 500km this year", current: 342, target: 500),
      Goal(title: "Complete 5 new trails", current: 3, target: 5),
      Goal(title: "Reach 50 hikes total", current: 47, target: 50),
    ],
    recentHikes: [
      RecentHike(
        name: "Blue Ridge Mountain",
        date: "Oct 20, 2024",
        distance: "8.5 km",
        duration: "3h 45m",
        elevation: 680,
        photos: 24,
        partners: ["Sarah J.", "Mike C."],
      ),
      RecentHike(
        name: "Emerald Lake Circuit",
        date: "Oct 15, 2024",
        distance: "5.2 km",
        duration: "2h 15m",
        elevation: 320,
        photos: 18,
        partners: ["Emily R."],
      ),
      RecentHike(
        name: "Summit Peak",
        date: "Oct 8, 2024",
        distance: "12.8 km",
        duration: "7h 20m",
        elevation: 1240,
        photos: 42,
        partners: ["Sarah J."],
      ),
    ],
    achievements: [
      Achievement(name: "Mountain Explorer", icon: "mountain", level: 3, earned: true),
      Achievement(name: "Eco Warrior", icon: "leaf", level: 2, earned: true),
      Achievement(name: "Safety Expert", icon: "shield", level: 4, earned: true),
      Achievement(name: "Social Hiker", icon: "users", level: 2, earned: true),
      Achievement(name: "Nature Photographer", icon: "camera", level: 1, earned: false),
      Achievement(name: "Peak Collector", icon: "flag", level: 1, earned: false),
    ],
    favoriteTrail: "Blue Ridge Mountain",
    favoriteTrailVisits: 8,
  );
}
