import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:prode_backend/models/user.dart';

class JwtService {
  final secret = "super_secret_key";

  String generateToken(User user) {
    final jwt = JWT({'userName': user.userName});

    return jwt.sign(SecretKey(secret));
  }
}
