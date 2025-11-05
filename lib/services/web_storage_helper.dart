import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';
import '../models/user_model.dart';

class WebStorageHelper {
  static final WebStorageHelper instance = WebStorageHelper._init();
  SharedPreferences? _prefs;

  WebStorageHelper._init();

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final hash = sha256.convert(bytes);
    return hash.toString();
  }

  Future<User?> createUser(User user) async {
    await init();

    try {
      // Get existing users
      List<User> users = await _getAllUsers();

      // Check if email already exists
      if (users.any((u) => u.email == user.email)) {
        return null;
      }

      // Hash password and create user
      final hashedPassword = hashPassword(user.password);
      final newUser = user.copyWith(
        id: users.length + 1,
        password: hashedPassword,
      );

      users.add(newUser);
      await _saveAllUsers(users);

      return newUser;
    } catch (e) {
      print('Error creating user: $e');
      return null;
    }
  }

  Future<User?> loginUser(String email, String password) async {
    await init();

    final hashedPassword = hashPassword(password);
    List<User> users = await _getAllUsers();

    try {
      return users.firstWhere(
        (user) => user.email == email && user.password == hashedPassword,
      );
    } catch (e) {
      return null;
    }
  }

  Future<bool> emailExists(String email) async {
    await init();
    List<User> users = await _getAllUsers();
    return users.any((user) => user.email == email);
  }

  Future<String?> generateResetToken(String email) async {
    await init();

    if (!await emailExists(email)) {
      return null;
    }

    final token = DateTime.now().millisecondsSinceEpoch.toString() +
        email.hashCode.toString();
    final expiresAt = DateTime.now().add(const Duration(hours: 1));

    await _prefs!.setString('reset_token_$email', token);
    await _prefs!.setString('reset_token_expires_$email', expiresAt.toIso8601String());

    return token;
  }

  Future<bool> verifyResetToken(String email, String token) async {
    await init();

    final storedToken = _prefs!.getString('reset_token_$email');
    final expiresAtStr = _prefs!.getString('reset_token_expires_$email');

    if (storedToken == null || expiresAtStr == null || storedToken != token) {
      return false;
    }

    final expiresAt = DateTime.parse(expiresAtStr);
    return DateTime.now().isBefore(expiresAt);
  }

  Future<bool> resetPassword(String email, String token, String newPassword) async {
    await init();

    if (!await verifyResetToken(email, token)) {
      return false;
    }

    List<User> users = await _getAllUsers();
    final userIndex = users.indexWhere((user) => user.email == email);

    if (userIndex == -1) {
      return false;
    }

    final hashedPassword = hashPassword(newPassword);
    users[userIndex] = users[userIndex].copyWith(password: hashedPassword);

    await _saveAllUsers(users);

    // Clear token
    await _prefs!.remove('reset_token_$email');
    await _prefs!.remove('reset_token_expires_$email');

    return true;
  }

  Future<User?> getUserByEmail(String email) async {
    await init();
    List<User> users = await _getAllUsers();

    try {
      return users.firstWhere((user) => user.email == email);
    } catch (e) {
      return null;
    }
  }

  Future<List<User>> _getAllUsers() async {
    await init();
    final usersJson = _prefs!.getString('users') ?? '[]';
    final List<dynamic> usersList = json.decode(usersJson);
    return usersList.map((userMap) => User.fromMap(userMap)).toList();
  }

  Future<void> _saveAllUsers(List<User> users) async {
    await init();
    final usersJson = json.encode(users.map((user) => user.toMap()).toList());
    await _prefs!.setString('users', usersJson);
  }
}

