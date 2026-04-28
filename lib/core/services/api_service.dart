import 'package:dio/dio.dart';
import '../../features/tasks/models/task.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  /// Récupère les [limit] premières tâches depuis l'API JSONPlaceholder.
  static Future<List<Task>> fetchRemoteTasks({int limit = 10}) async {
    final response = await _dio.get<List<dynamic>>(
      '/todos',
      queryParameters: {'_limit': limit},
    );
    return (response.data ?? [])
        .map((e) => Task.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
