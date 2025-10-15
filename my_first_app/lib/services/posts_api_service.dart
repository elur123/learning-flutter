import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class PostsApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  // GET - Fetch all posts
  Future<List<Post>> fetchPosts() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> decoded =
            jsonDecode(response.body) as List<dynamic>;
        return decoded
            .map((e) => Post.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load posts: HTTP ${response.statusCode}');
      }
    } on FormatException {
      throw Exception('Invalid response format');
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on TimeoutException {
      throw Exception('Request timed out');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // POST - Create new post
  Future<Post> createPost(String title, String body, int userId) async {
    try {
      final response = await http
          .post(
            Uri.parse(_baseUrl),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'title': title, 'body': body, 'userId': userId}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> decoded =
            jsonDecode(response.body) as Map<String, dynamic>;
        return Post.fromJson(decoded);
      } else {
        throw Exception('Failed to create post: HTTP ${response.statusCode}');
      }
    } on FormatException {
      throw Exception('Invalid response format');
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on TimeoutException {
      throw Exception('Request timed out');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // PUT - Update existing post
  Future<Post> updatePost(int id, String title, String body, int userId) async {
    try {
      final response = await http
          .put(
            Uri.parse('$_baseUrl/$id'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': id,
              'title': title,
              'body': body,
              'userId': userId,
            }),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded =
            jsonDecode(response.body) as Map<String, dynamic>;
        return Post.fromJson(decoded);
      } else {
        throw Exception('Failed to update post: HTTP ${response.statusCode}');
      }
    } on FormatException {
      throw Exception('Invalid response format');
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on TimeoutException {
      throw Exception('Request timed out');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // DELETE - Delete post
  Future<void> deletePost(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$_baseUrl/$id'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Failed to delete post: HTTP ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Network error: ${e.message}');
    } on TimeoutException {
      throw Exception('Request timed out');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
