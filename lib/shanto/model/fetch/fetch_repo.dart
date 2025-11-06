import 'package:dio/dio.dart';
import 'package:shanto_inilab/shanto/model/profile_model.dart';

import '../../../core/network/dio.dart';
import '../repo_model.dart';

class GitHubRepository {
  final Dio _dio = DioClient.instance;

  Future<GitHubProfile> getProfile(String username) async {
    try {
      String profilename = username;
      if (username.startsWith('https://github.com/')) {
        final uri = Uri.parse(username);
        profilename = uri.pathSegments.isNotEmpty
            ? uri.pathSegments.first
            : username;
      }

      final response = await _dio.get('/users/$profilename');
      return GitHubProfile.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('User not found.');
      }
      throw Exception('Failed to load user: ${e.message}');
    }
  }

  Future<List<GitHubRepo>> getProfileRepos(String username) async {
    try {
      final response = await _dio.get('/users/$username/repos');
      final List<dynamic> jsonList = response.data;
      return jsonList.map((json) => GitHubRepo.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Failed to load repositories: ${e.message}');
    }
  }
}
