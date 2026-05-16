import 'package:taskmanager/core/services/api_sservices.dart';

import '../core/constants/api_constants.dart';

class AuthRepository {
  final ApiService apiService = ApiService();

  Future<dynamic> login(String username, String password) async {
    final url = "${ApiConstants.login}?username=$username&password=$password";

    return await apiService.postApi(url);
  }
}
