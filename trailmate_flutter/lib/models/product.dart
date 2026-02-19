class Seller {
  final String name;
  final String type;
  final String location;
  final double rating;

  Seller({
    required this.name,
    required this.type,
    required this.location,
    required this.rating,
  });

  factory Seller.fromJson(Map<String, dynamic> json) {
    return Seller(
      name: json['name'] ?? 'Unknown Seller',
      type: json['type'] ?? 'Shop',
      location: json['location'] ?? 'Unknown',
      rating: (json['rating'] ?? 4.5).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type,
      'location': location,
      'rating': rating,
    };
  }
}

class Product {
  final int id;
  final String name;
  final String brand;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviews;
  final String category;
  final String condition;
  final List<String> features;
  final Seller seller;
  final String aiRecommendation;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.condition,
    required this.features,
    required this.seller,
    required this.aiRecommendation,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown Product',
      brand: json['brand'] ?? 'Unknown Brand',
      price: (json['price'] ?? 0.0).toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      rating: (json['rating'] ?? 4.0).toDouble(),
      reviews: json['reviews'] ?? 0,
      category: json['category'] ?? 'General',
      condition: json['condition'] ?? 'New',
      features: json['features'] != null
          ? List<String>.from(json['features'])
          : [],
      seller: json['seller'] != null
          ? Seller.fromJson(json['seller'])
          : Seller(name: 'Unknown', type: 'Shop', location: 'Unknown', rating: 4.5),
      aiRecommendation: json['aiRecommendation'] ?? 'Great product for hikers!',
      imageUrl: json['imageUrl'] ?? 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=800',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      'originalPrice': originalPrice,
      'rating': rating,
      'reviews': reviews,
      'category': category,
      'condition': condition,
      'features': features,
      'seller': seller.toJson(),
      'aiRecommendation': aiRecommendation,
      'imageUrl': imageUrl,
    };
  }
}
