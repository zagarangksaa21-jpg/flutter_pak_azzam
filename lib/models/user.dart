class User {
  final int? id;
  final String username;
  final String password;
  final String nama;
  final String nrp;
  final String role;
  final String pangkat;

  User({
    this.id,
    required this.username,
    required this.password,
    required this.nama,
    required this.nrp,
    required this.role,
    required this.pangkat,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'nama': nama,
      'nrp': nrp,
      'role': role,
      'pangkat': pangkat,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      nama: map['nama'],
      nrp: map['nrp'],
      role: map['role'],
      pangkat: map['pangkat'],
    );
  }
}
