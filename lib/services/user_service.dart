import 'package:prode_backend/models/user.dart';

class UserService {
  final users = [
    User(userName: "Diego", password: "1234"),
    User(userName: "Laura", password: "1234"),
  ];

  User? login(String username, String password) {
    try {
      return users.firstWhere(
        (u) => u.userName == username && u.password == password,
      );
    } catch (_) {
      return null;
    }
  }
}
