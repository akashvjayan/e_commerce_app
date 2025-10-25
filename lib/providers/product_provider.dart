import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  String _selectedCategory = 'All';
  bool _isLoading = false;

  List<Product> get products => _filteredProducts.isEmpty ? _products : _filteredProducts;
  List<Product> get allProducts => _products;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  final List<String> _categories = [
    'All',
    'Electronics',
    'Fashion',
    'Home & Garden',
    'Sports',
    'Books',
    'Beauty',
    'Automotive',
  ];

  List<String> get categories => _categories;

  ProductProvider() {
    _initializeProducts();
  }

  void _initializeProducts() {
    _products = [
      Product(
        id: '1',
        name: 'iPhone 15 Pro Max',
        price: 1199.99,
        description: 'The most advanced iPhone with titanium design and A17 Pro chip.',
        imageUrl: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=400',
        category: 'Electronics',
        rating: 4.8,
        reviews: 1247,
        inStock: true,
      ),
      Product(
        id: '2',
        name: 'Samsung Galaxy S24 Ultra',
        price: 1299.99,
        description: 'Premium Android smartphone with S Pen and advanced AI features.',
        imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400',
        category: 'Electronics',
        rating: 4.7,
        reviews: 892,
        inStock: true,
      ),
      Product(
        id: '3',
        name: 'MacBook Pro M3',
        price: 1999.99,
        description: 'Powerful laptop with M3 chip for professional workflows.',
        imageUrl: 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400',
        category: 'Electronics',
        rating: 4.9,
        reviews: 634,
        inStock: true,
      ),
      Product(
        id: '4',
        name: 'Nike Air Max 270',
        price: 149.99,
        description: 'Comfortable running shoes with Air Max technology.',
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400',
        category: 'Fashion',
        rating: 4.5,
        reviews: 423,
        inStock: true,
      ),
      Product(
        id: '5',
        name: 'Adidas Ultraboost 22',
        price: 179.99,
        description: 'High-performance running shoes with Boost technology.',
        imageUrl: 'https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=400',
        category: 'Fashion',
        rating: 4.6,
        reviews: 567,
        inStock: true,
      ),
      Product(
        id: '6',
        name: 'Sony WH-1000XM5',
        price: 399.99,
        description: 'Industry-leading noise canceling wireless headphones.',
        imageUrl: 'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=400',
        category: 'Electronics',
        rating: 4.8,
        reviews: 789,
        inStock: true,
      ),
      Product(
        id: '7',
        name: 'Dyson V15 Detect',
        price: 649.99,
        description: 'Powerful cordless vacuum with laser dust detection.',
        imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
        category: 'Home & Garden',
        rating: 4.7,
        reviews: 234,
        inStock: true,
      ),
      Product(
        id: '8',
        name: 'Wilson Pro Staff',
        price: 249.99,
        description: 'Professional tennis racket for advanced players.',
        imageUrl: 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=400',
        category: 'Sports',
        rating: 4.6,
        reviews: 156,
        inStock: true,
      ),
      Product(
        id: '9',
        name: 'The Psychology of Money',
        price: 16.99,
        description: 'Timeless lessons on wealth, greed, and happiness.',
        imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
        category: 'Books',
        rating: 4.8,
        reviews: 3456,
        inStock: true,
      ),
      Product(
        id: '10',
        name: 'SK-II Facial Treatment Essence',
        price: 199.99,
        description: 'Luxury skincare essence with Pitera complex.',
        imageUrl: 'https://images.unsplash.com/photo-1570194065650-d99fb4bedf0a?w=400',
        category: 'Beauty',
        rating: 4.7,
        reviews: 892,
        inStock: true,
      ),
    ];
    _filteredProducts = _products;
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category == 'All') {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products.where((product) => product.category == category).toList();
    }
    notifyListeners();
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products.where((product) {
        return product.name.toLowerCase().contains(query.toLowerCase()) ||
               product.description.toLowerCase().contains(query.toLowerCase()) ||
               product.category.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void sortProducts(String sortBy) {
    switch (sortBy) {
      case 'Price Low to High':
        _filteredProducts.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price High to Low':
        _filteredProducts.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Rating':
        _filteredProducts.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Name A-Z':
        _filteredProducts.sort((a, b) => a.name.compareTo(b.name));
        break;
      default:
        break;
    }
    notifyListeners();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> getFeaturedProducts() {
    return _products.where((product) => product.rating >= 4.7).take(6).toList();
  }

  List<Product> getPopularProducts() {
    return _products.where((product) => product.reviews >= 500).take(8).toList();
  }
}
