import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/project_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.propstake.ai/api/dld';
  static const String endpoint = '?page=1&page_size=1&location_country=PK';

  Future<ProjectResponse> fetchProject() async {
    final response = await http.get(Uri.parse('$baseUrl$endpoint'));

    if (response.statusCode == 200) {
      return ProjectResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load project: ${response.statusCode}');
    }
  }
}