import 'package:login/data/models/login_response.dart';
import 'package:login/data/sources/auth_remote_source.dart';

class AuthRepository {
  final AuthRemoteSource authRemoteSource;

  AuthRepository(this.authRemoteSource);

  Future<LoginResponse> login({
    required String mobile,
    required String password,
  }) async {
    final response = await authRemoteSource.login(
      mobile: mobile,
      password: password,
    );
    return LoginResponse.fromJson(response);
  }
}
