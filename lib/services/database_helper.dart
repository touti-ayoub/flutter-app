import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/user_model.dart';
import 'web_storage_helper.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Use web storage on web platform');
    }
    if (_database != null) return _database!;
    _database = await _initDB('travel_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const textTypeNullable = 'TEXT';

    await db.execute('''
      CREATE TABLE users (
        id $idType,
        email $textType UNIQUE,
        password $textType,
        fullName $textType,
        phoneNumber $textTypeNullable,
        createdAt $textType
      )
    ''');

    // Create password reset tokens table
    await db.execute('''
      CREATE TABLE reset_tokens (
        id $idType,
        email $textType,
        token $textType,
        expiresAt $textType,
        used INTEGER DEFAULT 0
      )
    ''');
  }

  // Hash password using SHA-256
  String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final hash = sha256.convert(bytes);
    return hash.toString();
  }

  // Create a new user
  Future<User?> createUser(User user) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.createUser(user);
    }

    final db = await database;

    try {
      // Hash the password before storing
      final hashedPassword = hashPassword(user.password);
      final userWithHashedPassword = user.copyWith(password: hashedPassword);

      final id = await db.insert('users', userWithHashedPassword.toMap());
      return userWithHashedPassword.copyWith(id: id);
    } catch (e) {
      print('Error creating user: $e');
      return null;
    }
  }

  // Login user
  Future<User?> loginUser(String email, String password) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.loginUser(email, password);
    }

    final db = await database;
    final hashedPassword = hashPassword(password);

    final maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, hashedPassword],
    );

    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  // Check if email exists
  Future<bool> emailExists(String email) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.emailExists(email);
    }

    final db = await database;
    final maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return maps.isNotEmpty;
  }

  // Generate password reset token
  Future<String?> generateResetToken(String email) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.generateResetToken(email);
    }

    final db = await database;

    // Check if user exists
    final userExists = await emailExists(email);
    if (!userExists) {
      return null;
    }

    // Generate a simple token (in production, use a more secure method)
    final token = DateTime.now().millisecondsSinceEpoch.toString() +
        email.hashCode.toString();
    final expiresAt = DateTime.now().add(const Duration(hours: 1));

    await db.insert('reset_tokens', {
      'email': email,
      'token': token,
      'expiresAt': expiresAt.toIso8601String(),
      'used': 0,
    });

    return token;
  }

  // Verify reset token
  Future<bool> verifyResetToken(String email, String token) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.verifyResetToken(email, token);
    }

    final db = await database;

    final maps = await db.query(
      'reset_tokens',
      where: 'email = ? AND token = ? AND used = 0',
      whereArgs: [email, token],
    );

    if (maps.isEmpty) {
      return false;
    }

    final expiresAt = DateTime.parse(maps.first['expiresAt'] as String);
    return DateTime.now().isBefore(expiresAt);
  }

  // Reset password
  Future<bool> resetPassword(String email, String token, String newPassword) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.resetPassword(email, token, newPassword);
    }

    final db = await database;

    // Verify token
    final isValidToken = await verifyResetToken(email, token);
    if (!isValidToken) {
      return false;
    }

    // Update password
    final hashedPassword = hashPassword(newPassword);
    final updateCount = await db.update(
      'users',
      {'password': hashedPassword},
      where: 'email = ?',
      whereArgs: [email],
    );

    if (updateCount > 0) {
      // Mark token as used
      await db.update(
        'reset_tokens',
        {'used': 1},
        where: 'email = ? AND token = ?',
        whereArgs: [email, token],
      );
      return true;
    }

    return false;
  }

  // Get user by email
  Future<User?> getUserByEmail(String email) async {
    // Use web storage on web platform
    if (kIsWeb) {
      return await WebStorageHelper.instance.getUserByEmail(email);
    }

    final db = await database;

    final maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    }
    return null;
  }

  // Update user profile
  Future<bool> updateUser(User user) async {
    if (kIsWeb) {
      // Web storage doesn't support update yet, would need to implement
      throw UnimplementedError('Update user not implemented for web');
    }

    final db = await database;

    final updateCount = await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );

    return updateCount > 0;
  }

  // Close database
  Future close() async {
    if (kIsWeb) return; // No database to close on web
    final db = await database;
    db.close();
  }
}

