import 'package:core/network/api_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:login/data/models/login_response.dart';
import 'package:login/data/respositories/auth_repository.dart';
import 'package:login/data/sources/auth_remote_source.dart';

final authRemoteSource = Provider(
  (ref) => AuthRemoteSource(ref.read(apiClientProvider)),
);

final authRepository = Provider(
  (ref) => AuthRepository(ref.read(authRemoteSource)),
);

final loginProvider = StateNotifierProvider<LoginNotifer, LoginState>(
  (ref) => LoginNotifer(ref.read(authRepository)),
);

class LoginNotifer extends StateNotifier<LoginState> {
  final AuthRepository repository;
  LoginNotifer(this.repository) : super(LoginState());

  Future<void> login(String mobile, String password) async {
    try {
      state = LoginState(isLoading: true);
      final response = await repository.login(
        mobile: mobile,
        password: password,
      );
      state = LoginState(isLoading: false, loginResponse: response);
    } catch (e) {
      state = LoginState(isLoading: false, errorMessage: e.toString());
    }
  }
}

class LoginState {
  final bool isLoading;
  final String? errorMessage;
  final LoginResponse? loginResponse;

  LoginState({this.isLoading = false, this.errorMessage, this.loginResponse});
}
