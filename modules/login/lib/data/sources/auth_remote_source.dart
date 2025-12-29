import 'package:core/core.dart';

class AuthRemoteSource {
  final ApiClient apiClient;

  AuthRemoteSource(this.apiClient);

  Future<Map<String, dynamic>> login({
    required String mobile,
    required String password,
  }) {
    return apiClient.post(
      ApiConstants.baseUrl + ApiConstants.loginEndpoint,
      body: {"mobile": mobile, "password": password},
    );
  }
}
