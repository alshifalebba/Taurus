import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<dynamic> getApi(String url) async {
    final response = await http.get(Uri.parse(url));

    return jsonDecode(response.body);
  }

  Future<dynamic> postApi(String url) async {
    final response = await http.post(Uri.parse(url));

    return jsonDecode(response.body);
  }
}
