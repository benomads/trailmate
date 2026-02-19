import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user.dart';
import '../models/trail.dart';
import '../models/group_hike.dart';
import '../models/partner.dart';
import '../models/product.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  Map<String, dynamic>? _currentUser;

  factory ApiService() {
    return _instance;
  }

  ApiService._internal();

  // Android emulator uses 10.0.2.2 to access host localhost
  // iOS simulator uses localhost
  // Web uses localhost
  String get baseUrl {
    if (kIsWeb) return 'http://localhost:8080/api';
    if (Platform.isAndroid) return 'http://10.0.2.2:8080/api';
    return 'http://localhost:8080/api';
  }

  // Helper for headers
  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Authentication
  Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: headers,
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _currentUser = {'userId': data['id'], 'email': email, 'name': name};
      return data;
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Registration failed');
    }
  }

  Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _currentUser = {
        'userId': data['id'],
        'email': email,
        'name': data['name'],
      };
      return data;
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Login failed');
    }
  }

  Map<String, dynamic>? getCurrentUser() {
    return _currentUser;
  }

  void logout() {
    _currentUser = null;
    try {
      fb.FirebaseAuth.instance.signOut();
      GoogleSignIn().signOut();
    } catch (_) {}
  }

  // Social Login - Google
  Future<Map<String, dynamic>> loginWithGoogle() async {
    fb.User? firebaseUser;

    if (kIsWeb) {
      // Web: use Firebase signInWithPopup directly (google_sign_in's signIn() is deprecated on web)
      final googleProvider = fb.GoogleAuthProvider();
      final userCredential = await fb.FirebaseAuth.instance.signInWithPopup(googleProvider);
      firebaseUser = userCredential.user;
    } else {
      // Mobile: use google_sign_in package
      final googleSignIn = GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception('Google sign-in cancelled');
      }
      final googleAuth = await googleUser.authentication;
      final credential = fb.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await fb.FirebaseAuth.instance.signInWithCredential(credential);
      firebaseUser = userCredential.user;
    }

    if (firebaseUser == null) {
      throw Exception('Firebase authentication failed');
    }

    final name = firebaseUser.displayName ?? 'User';
    final email = firebaseUser.email ?? '';

    // Try to register/login on our backend
    try {
      final data = await loginUser(email: email, password: 'firebase_${firebaseUser.uid}');
      return data;
    } catch (_) {
      // If login fails, try registering
      try {
        final data = await registerUser(
          name: name,
          email: email,
          password: 'firebase_${firebaseUser.uid}',
        );
        return data;
      } catch (_) {
        // If register also fails (maybe user exists with different password), just set current user
        _currentUser = {'userId': 0, 'email': email, 'name': name};
        return _currentUser!;
      }
    }
  }

  // Social Login - Facebook
  Future<Map<String, dynamic>> loginWithFacebook() async {
    final facebookProvider = fb.FacebookAuthProvider();
    final userCredential = await fb.FirebaseAuth.instance.signInWithProvider(facebookProvider);
    final firebaseUser = userCredential.user;
    if (firebaseUser == null) {
      throw Exception('Facebook authentication failed');
    }

    final name = firebaseUser.displayName ?? 'User';
    final email = firebaseUser.email ?? '${firebaseUser.uid}@facebook.com';

    try {
      final data = await loginUser(email: email, password: 'firebase_${firebaseUser.uid}');
      return data;
    } catch (_) {
      try {
        final data = await registerUser(
          name: name,
          email: email,
          password: 'firebase_${firebaseUser.uid}',
        );
        return data;
      } catch (_) {
        _currentUser = {'userId': 0, 'email': email, 'name': name};
        return _currentUser!;
      }
    }
  }

  // Change Password
  Future<Map<String, dynamic>> changePassword({
    required int userId,
    required String oldPassword,
    required String newPassword,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/auth/change-password'),
      headers: headers,
      body: jsonEncode({
        'userId': userId,
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception(data['message'] ?? 'Failed to change password');
    }
  }

  // Change Email
  Future<Map<String, dynamic>> changeEmail({
    required int userId,
    required String newEmail,
    required String password,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/auth/change-email'),
      headers: headers,
      body: jsonEncode({
        'userId': userId,
        'newEmail': newEmail,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception(data['message'] ?? 'Failed to change email');
    }
  }

  // Search partners by location
  Future<List<Partner>> searchPartners(String location) async {
    final response = await http.get(
      Uri.parse('$baseUrl/partners/search?location=$location'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Partner.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search partners');
    }
  }

  // Get trails by difficulty
  Future<List<Trail>> getTrailsByDifficulty(String difficulty) async {
    final response = await http.get(
      Uri.parse('$baseUrl/trails/difficulty/$difficulty'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Trail.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load trails');
    }
  }

  // Trails
  Future<List<Trail>> getTrails() async {
    final response = await http.get(
      Uri.parse('$baseUrl/trails'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Trail.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load trails');
    }
  }

  Future<Trail> getTrailById(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/trails/$id'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return Trail.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load trail details');
    }
  }

  // Group Hikes
  Future<List<GroupHike>> getGroupHikes() async {
    final response = await http.get(
      Uri.parse('$baseUrl/group-hikes'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => GroupHike.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load group hikes');
    }
  }

  Future<void> joinGroupHike(int id, {int? userId}) async {
    final currentUser = getCurrentUser();
    final uid = userId ?? currentUser?['userId'];
    final uri = uid != null
        ? '$baseUrl/group-hikes/$id/join?userId=$uid'
        : '$baseUrl/group-hikes/$id/join';
    final response = await http.post(
      Uri.parse(uri),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to join group hike');
    }
  }

  Future<GroupHike> createGroupHike(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/group-hikes'),
      headers: headers,
      body: jsonEncode(data),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return GroupHike.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create group hike');
    }
  }

  // Partners
  Future<List<Partner>> getPartners() async {
    final response = await http.get(
      Uri.parse('$baseUrl/partners'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Partner.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load partners');
    }
  }

  // User Profile
  Future<UserProfile> getProfile(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile/$id'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return UserProfile.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load user profile');
    }
  }

  Future<UserProfile> getProfileByEmail(String email) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile/email/$email'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return UserProfile.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load user profile');
    }
  }

  Future<UserProfile> updateProfile({
    required int userId,
    String? name,
    String? experience,
    String? location,
    String? bio,
    String? avatar,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/profile/$userId'),
      headers: headers,
      body: jsonEncode({
        'name': name,
        'experience': experience,
        'location': location,
        'bio': bio,
        'avatar': avatar,
      }),
    );

    if (response.statusCode == 200) {
      return UserProfile.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update profile');
    }
  }

  // Products
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products/category/$category'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<Product> createProduct({
    required String name,
    required String brand,
    required double price,
    double? originalPrice,
    required String category,
    required String condition,
    required List<String> features,
    String? imageUrl,
    required String sellerName,
    required String sellerType,
    required String sellerLocation,
    double? sellerRating,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/products'),
      headers: headers,
      body: jsonEncode({
        'name': name,
        'brand': brand,
        'price': price,
        'originalPrice': originalPrice,
        'category': category,
        'condition': condition,
        'features': features,
        'imageUrl': imageUrl ?? 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800',
        'aiRecommendation': 'Great product for hikers!',
        'sellerName': sellerName,
        'sellerType': sellerType,
        'sellerLocation': sellerLocation,
        'sellerRating': sellerRating ?? 4.5,
      }),
    );

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create product');
    }
  }

  Future<void> deleteProduct(int productId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/products/$productId'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete product');
    }
  }

  // Favorites
  Future<List<int>> getFavoriteTrails(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favorites/user/$userId/trails'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((id) => id as int).toList();
    } else {
      throw Exception('Failed to load favorite trails');
    }
  }

  Future<List<int>> getFavoriteProducts(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favorites/user/$userId/products'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((id) => id as int).toList();
    } else {
      throw Exception('Failed to load favorite products');
    }
  }

  Future<bool> isFavorite(int userId, int itemId, String itemType) async {
    final response = await http.get(
      Uri.parse('$baseUrl/favorites/check?userId=$userId&itemId=$itemId&itemType=$itemType'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['isFavorite'] ?? false;
    }
    return false;
  }

  Future<Map<String, dynamic>> toggleFavorite(int userId, int itemId, String itemType) async {
    final response = await http.post(
      Uri.parse('$baseUrl/favorites/toggle'),
      headers: headers,
      body: jsonEncode({
        'userId': userId,
        'itemId': itemId,
        'itemType': itemType,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to toggle favorite');
    }
  }

  // AI Chat (Gemini) — supports text and media (base64 image/video)
  Future<String> aiChat(String message, {String? context, String? mediaBase64, String? mimeType}) async {
    final body = <String, dynamic>{
      'message': message,
      'context': context,
    };
    if (mediaBase64 != null) {
      body['media'] = mediaBase64;
      body['mimeType'] = mimeType ?? 'image/jpeg';
    }

    final response = await http.post(
      Uri.parse('$baseUrl/ai/chat'),
      headers: headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['reply'] ?? 'No response';
    } else {
      throw Exception('Failed to get AI response');
    }
  }

  // Hiking History
  Future<Map<String, dynamic>> recordHike({
    required int userId,
    int? trailId,
    required String trailName,
    required String date,
    required String distance,
    required String duration,
    int? elevation,
    int? photos,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/hiking-history'),
      headers: headers,
      body: jsonEncode({
        'userId': userId,
        'trailId': trailId,
        'trailName': trailName,
        'date': date,
        'distance': distance,
        'duration': duration,
        'elevation': elevation ?? 0,
        'photos': photos ?? 0,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to record hike');
    }
  }

  Future<List<Map<String, dynamic>>> getHikingHistory(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/hiking-history/user/$userId'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((h) => h as Map<String, dynamic>).toList();
    } else {
      throw Exception('Failed to load hiking history');
    }
  }

  // Settings / User Preferences
  Future<Map<String, dynamic>> getSettings(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/settings/$userId'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load settings');
    }
  }

  Future<Map<String, dynamic>> updateSettings({
    required int userId,
    String? distanceUnit,
    String? language,
    bool? darkMode,
    bool? notificationsEnabled,
    bool? locationEnabled,
  }) async {
    final response = await http.put(
      Uri.parse('$baseUrl/settings/$userId'),
      headers: headers,
      body: jsonEncode({
        'distanceUnit': distanceUnit,
        'language': language,
        'darkMode': darkMode,
        'notificationsEnabled': notificationsEnabled,
        'locationEnabled': locationEnabled,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to update settings');
    }
  }

  // Group Hike Participants
  Future<void> leaveGroupHike(int hikeId, int userId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/group-hikes/$hikeId/leave?userId=$userId'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to leave group hike');
    }
  }

  // Messages
  Future<Map<String, dynamic>> sendMessage(int senderId, int receiverId, String content) async {
    final response = await http.post(
      Uri.parse('$baseUrl/messages'),
      headers: headers,
      body: jsonEncode({
        'senderId': senderId,
        'receiverId': receiverId,
        'content': content,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to send message');
    }
  }

  Future<List<Map<String, dynamic>>> getConversation(int userId1, int userId2) async {
    final response = await http.get(
      Uri.parse('$baseUrl/messages/conversation?userId1=$userId1&userId2=$userId2'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((m) => m as Map<String, dynamic>).toList();
    } else {
      throw Exception('Failed to load conversation');
    }
  }

  Future<List<Map<String, dynamic>>> getConversations(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/messages/conversations/$userId'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((c) => c as Map<String, dynamic>).toList();
    } else {
      throw Exception('Failed to load conversations');
    }
  }

  Future<int> getUnreadMessageCount(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/messages/unread/$userId'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['count'] ?? 0;
    }
    return 0;
  }

  Future<void> markConversationAsRead(int userId, int partnerId) async {
    await http.put(
      Uri.parse('$baseUrl/messages/conversation/read?userId=$userId&partnerId=$partnerId'),
      headers: headers,
    );
  }

  // Weather
  Future<Map<String, dynamic>> getWeather(double lat, double lng) async {
    final response = await http.get(
      Uri.parse('$baseUrl/weather?lat=$lat&lng=$lng'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load weather');
    }
  }

  // Monthly Stats
  Future<List<Map<String, dynamic>>> getMonthlyStats(int userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profile/$userId/monthly-stats'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((m) => m as Map<String, dynamic>).toList();
    } else {
      throw Exception('Failed to load monthly stats');
    }
  }
}
