import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static final SessionManager instance = SessionManager._init();
  static SharedPreferences? _prefs;

  SessionManager._init();

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveUserSession(int userId, String email, String fullName) async {
    await init();
    await _prefs!.setInt('userId', userId);
    await _prefs!.setString('email', email);
    await _prefs!.setString('fullName', fullName);
    await _prefs!.setBool('isLoggedIn', true);
  }

  Future<bool> isLoggedIn() async {
    await init();
    return _prefs!.getBool('isLoggedIn') ?? false;
  }

  Future<int?> getUserId() async {
    await init();
    return _prefs!.getInt('userId');
  }

  Future<String?> getUserEmail() async {
    await init();
    return _prefs!.getString('email');
  }

  Future<String?> getUserFullName() async {
    await init();
    return _prefs!.getString('fullName');
  }

  Future<void> clearSession() async {
    await init();
    await _prefs!.clear();
  }
}

