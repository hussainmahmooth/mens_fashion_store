import 'package:flutter/material.dart';
import '../models/user_model.dart';

/// Auth state management
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel _currentUser = const UserModel(
    id: 'usr_001',
    name: 'Ahmad Al-Rashid',
    email: 'ahmad.rashid@email.com',
    phone: '+966 50 123 4567',
    avatarUrl: 'assets/images/logo/logo_mark.png',
    address: '123 King Fahd Road, Al Olaya District',
    city: 'Riyadh',
    country: 'Saudi Arabia',
  );

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserModel? get currentUser => _isLoggedIn ? _currentUser : null;

  /// Mock login — accepts any non-empty email/password
  Future<bool> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    _isLoading = false;
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }

  /// Google OAuth Integration
  Future<bool> loginWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Fallback for demo purposes without GCP configuration
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = const UserModel(
      id: 'google_mock_1',
      name: 'Demo Google User',
      email: 'demo@google.com',
      avatarUrl: 'assets/images/logo/logo_mark.png',
    );
    _isLoggedIn = true;

    _isLoading = false;
    notifyListeners();
    return _isLoggedIn;
  }

  /// Mock registration
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    _currentUser = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      avatarUrl: 'assets/images/logo/logo_mark.png',
    );

    _isLoading = false;
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }

  void loginAsGuest() {
    _isLoggedIn = false;
    _errorMessage = null;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateUser(UserModel updated) {
    _currentUser = updated;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
