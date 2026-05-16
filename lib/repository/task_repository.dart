import 'package:taskmanager/core/services/api_sservices.dart';

import '../core/constants/api_constants.dart';

class TaskRepository {
  final ApiService apiService = ApiService();

  Future<dynamic> getTasks(String token) async {
    final url = "${ApiConstants.listTask}?token=$token";

    return await apiService.getApi(url);
  }

  Future<dynamic> addTask({
    required String title,
    required String description,
    required String date,
    required String category,
  }) async {
    final url =
        "${ApiConstants.addTask}?title=$title&description=$description&task_date=$date&category=$category";

    return await apiService.postApi(url);
  }
}
