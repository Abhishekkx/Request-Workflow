import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _userKey = 'current_user';
  static const String _isLoggedInKey = 'is_logged_in';

  // Mock users for demo
  static final List<User> _mockUsers = [
    User(
      id: '1',
      name: 'John Doe',
      email: 'john@example.com',
      role: UserRole.endUser,
    ),
    User(
      id: '2',
      name: 'Jane Smith',
      email: 'jane@example.com',
      role: UserRole.receiver,
    ),
    User(
      id: '3',
      name: 'Bob Wilson',
      email: 'bob@example.com',
      role: UserRole.endUser,
    ),
  ];

  Future<User?> login(String email, String password) async {
    // Simple mock authentication
    final user = _mockUsers.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception('User not found'),
    );

    if (password == 'password123') {
      await _saveUser(user);
      return user;
    }
    throw Exception('Invalid credentials');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.setBool(_isLoggedInKey, false);
  }

  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
    
    if (!isLoggedIn) return null;

    final userJson = prefs.getString(_userKey);
    if (userJson == null) return null;

    // For simplicity, we'll return a mock user based on stored email
    final email = userJson;
    return _mockUsers.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception('User not found'),
    );
  }

  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, user.email);
    await prefs.setBool(_isLoggedInKey, true);
  }

  List<User> getMockUsers() => _mockUsers;
}