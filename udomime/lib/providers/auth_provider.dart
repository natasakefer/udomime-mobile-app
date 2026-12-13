import 'package:flutter/foundation.dart';

class MockUserAccount {
  const MockUserAccount({
    required this.name,
    required this.email,
    required this.password,
    required this.isAdmin,
    this.location = '',
    this.phone = '',
  });

  final String name;
  final String email;
  final String password;
  final bool isAdmin;
  final String location;
  final String phone;

  MockUserAccount copyWith({
    String? name,
    String? email,
    String? password,
    bool? isAdmin,
    String? location,
    String? phone,
  }) {
    return MockUserAccount(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      isAdmin: isAdmin ?? this.isAdmin,
      location: location ?? this.location,
      phone: phone ?? this.phone,
    );
  }
}

class AuthProvider extends ChangeNotifier {
  static const MockUserAccount _mockAdminAccount = MockUserAccount(
    name: 'Admin UdomiMe',
    email: 'admin@udomime.rs',
    password: 'AdminPassword123!',
    isAdmin: true,
  );

  static final List<MockUserAccount> _mockUsers = [
    _mockAdminAccount,
    const MockUserAccount(
      name: 'Ana Petrović',
      email: 'ana.petrovic@udomime.rs',
      password: 'UserPassword123!',
      isAdmin: false,
      location: 'Novi Sad',
    ),
  ];

  MockUserAccount? _currentUser;

  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  String get name => _currentUser?.name ?? '';
  String get email => _currentUser?.email ?? '';
  String get location => _currentUser?.location ?? '';
  String get phone => _currentUser?.phone ?? '';
  String get roleLabel {
    if (!isLoggedIn) return 'Gost';
    return isAdmin ? 'Administrator' : 'Korisnik';
  }

  bool login({required String email, required String password}) {
    final cleanEmail = email.trim().toLowerCase();

    for (final account in _mockUsers) {
      if (account.email.toLowerCase() == cleanEmail &&
          account.password == password) {
        _currentUser = account;
        notifyListeners();
        return true;
      }
    }

    // Ako korisnik unese bilo koji drugi validan imejl/lozinku koji nije admin nalog,
    // prijavljuje se kao običan korisnik (isAdmin: false).
    if (cleanEmail != _mockAdminAccount.email.toLowerCase()) {
      _currentUser = MockUserAccount(
        name: _deriveNameFromEmail(cleanEmail),
        email: email.trim(),
        password: password,
        isAdmin: false,
      );
      notifyListeners();
      return true;
    }

    return false;
  }

  void register({
    required String name,
    required String email,
    required String password,
  }) {
    final cleanEmail = email.trim();
    final newUser = MockUserAccount(
      name: name.trim(),
      email: cleanEmail,
      password: password,
      isAdmin: false, // novi korisnici su uvek obični korisnici (isAdmin: false)
    );
    _mockUsers.add(newUser);
    _currentUser = newUser;
    notifyListeners();
  }

  void updateProfile({
    required String name,
    String? location,
    String? phone,
  }) {
    final current = _currentUser;
    if (current == null) return;

    final updated = current.copyWith(
      name: name.trim(),
      location: location != null ? location.trim() : current.location,
      phone: phone != null ? phone.trim() : current.phone,
    );

    _currentUser = updated;

    final index = _mockUsers.indexWhere(
      (u) => u.email.toLowerCase() == current.email.toLowerCase(),
    );
    if (index != -1) {
      _mockUsers[index] = updated;
    }

    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  String _deriveNameFromEmail(String email) {
    final prefix = email.split('@').first.replaceAll('.', ' ').trim();
    if (prefix.isEmpty) return 'Korisnik UdomiMe';
    return prefix
        .split(' ')
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }
}
