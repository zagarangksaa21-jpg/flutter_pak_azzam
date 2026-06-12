import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _keyUserId = 'user_id';
  static const String _keyUserName = 'user_nama';
  static const String _keyUserRole = 'user_role';
  static const String _keyUserNrp = 'user_nrp';
  static const String _keyUserPangkat = 'user_pangkat';
  static const String _keyIsLoggedIn = 'is_logged_in';

  static User? currentUser;

  static const _dummyUsers = [
    {
      'id': 1,
      'username': 'admin',
      'password': '123',
      'nama': 'Administrator',
      'nrp': 'ADM001',
      'role': 'admin',
      'pangkat': 'AKBP',
    },
    {
      'id': 2,
      'username': 'petugas1',
      'password': '123',
      'nama': 'Budi Santoso',
      'nrp': 'PTG001',
      'role': 'petugas',
      'pangkat': 'BRIGADIR',
    },
  ];

  static Future<User?> login(String username, String password) async {
    final match = _dummyUsers.cast<Map<String, dynamic>>().where(
          (u) => u['username'] == username && u['password'] == password,
        );
    if (match.isEmpty) return null;

    final u = match.first;
    final user = User(
      id: u['id'] as int,
      username: u['username'] as String,
      password: u['password'] as String,
      nama: u['nama'] as String,
      nrp: u['nrp'] as String,
      role: u['role'] as String,
      pangkat: u['pangkat'] as String,
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, user.id!);
    await prefs.setString(_keyUserName, user.nama);
    await prefs.setString(_keyUserRole, user.role);
    await prefs.setString(_keyUserNrp, user.nrp);
    await prefs.setString(_keyUserPangkat, user.pangkat);
    await prefs.setBool(_keyIsLoggedIn, true);
    currentUser = user;

    return user;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    currentUser = null;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  static Future<User?> getStoredUser() async {
    final prefs = await SharedPreferences.getInstance();
    final isLogged = prefs.getBool(_keyIsLoggedIn) ?? false;
    if (!isLogged) return null;

    final id = prefs.getInt(_keyUserId);
    final nama = prefs.getString(_keyUserName);
    final role = prefs.getString(_keyUserRole);
    final nrp = prefs.getString(_keyUserNrp);
    final pangkat = prefs.getString(_keyUserPangkat);

    if (id == null || nama == null || role == null || nrp == null || pangkat == null) {
      return null;
    }

    return User(
      id: id,
      username: '',
      password: '',
      nama: nama,
      nrp: nrp,
      role: role,
      pangkat: pangkat,
    );
  }
}
