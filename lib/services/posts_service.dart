import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

Future<List<Post>> fetchPosts() async {
  try {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Ошибка загрузки данных: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Ошибка сети: $e');
  }
}

