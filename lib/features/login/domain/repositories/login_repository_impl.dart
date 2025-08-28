import 'package:archi_core/features/login/domain/entities/user.dart';
import 'package:archi_core/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  @override
  Future<User?> login(String email, String password) async {
    // Depende de que servicio usaremos

    await Future.delayed(const Duration(seconds: 1));
    if (email == 'admin@test.com' && password == "1234") {
      return (User(id: "1", email: email));
    }
    return null;
  }
}
