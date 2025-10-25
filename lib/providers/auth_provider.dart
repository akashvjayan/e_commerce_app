import 'package:flutter/foundation.dart';
// Removed persistence for demo session cleanup

enum UserRole { user, admin }

class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? avatarUrl;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.avatarUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role.name,
      'avatarUrl': avatarUrl,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.user,
      ),
      avatarUrl: json['avatarUrl'],
    );
  }
}

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.role == UserRole.admin;

  Future<void> login(String email, String password, {bool isAdmin = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Demo credentials
      if (isAdmin) {
        if (email == 'admin@realeasz.com' && password == 'admin@123') {
          _currentUser = User(
            id: 'admin_001',
            email: email,
            name: 'Admin User',
            role: UserRole.admin,
            avatarUrl: null,
          );
        } else {
          throw Exception('Invalid admin credentials');
        }
      } else {
        if (email == 'user@realeasz.com' && password == 'user@123') {
          _currentUser = User(
            id: 'user_001',
            email: email,
            name: 'John Doe',
            role: UserRole.user,
            avatarUrl: null,
          );
        } else {
          throw Exception('Invalid user credentials');
        }
      }

      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _currentUser = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  // Removed persistence methods to disable demo session

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
