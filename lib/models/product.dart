class Product {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviews;
  final bool inStock;
  final List<String>? images;
  final Map<String, dynamic>? specifications;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.category,
    this.rating = 0.0,
    this.reviews = 0,
    this.inStock = true,
    this.images,
    this.specifications,
  });

  factory Product.empty() {
    return Product(
      id: '',
      name: '',
      price: 0.0,
      description: '',
      imageUrl: '',
      category: '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
      'category': category,
      'rating': rating,
      'reviews': reviews,
      'inStock': inStock,
      'images': images,
      'specifications': specifications,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      imageUrl: json['imageUrl'],
      category: json['category'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviews: json['reviews'] ?? 0,
      inStock: json['inStock'] ?? true,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      specifications: json['specifications'],
    );
  }

  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? description,
    String? imageUrl,
    String? category,
    double? rating,
    int? reviews,
    bool? inStock,
    List<String>? images,
    Map<String, dynamic>? specifications,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      inStock: inStock ?? this.inStock,
      images: images ?? this.images,
      specifications: specifications ?? this.specifications,
    );
  }

  // Legacy methods for backward compatibility
  Map<String, dynamic> toMap() => toJson();
  factory Product.fromMap(Map<String, dynamic> map) => Product.fromJson(map);
}