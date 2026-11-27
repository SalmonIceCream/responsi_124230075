import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  static const _key = 'isLoggedIn';
  static const _userKey = 'username';
  static const _Password = '124230075';

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userKey) ?? 'User';
  }

  /// Login menggunakan username bebas (3-10 karakter) & password NIM (124230075)
  Future<bool> login(String username, String password) async {
    final u = username.trim();
    final p = password.trim();
    if (u.length < 3 || u.length > 10 || p != _Password) {
      return false;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
    await prefs.setString(_userKey, u);
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    await prefs.remove(_userKey);
  }
}
