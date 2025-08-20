import 'package:http/http.dart' as http;
import 'dart:convert';
import '../model/blog_post.dart';

class BlogService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static List<BlogPost> localPosts = [];

  static Future<List<BlogPost>> fetchPosts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/posts'));
      if (response.statusCode == 200) {
        List<dynamic> jsonData = json.decode(response.body);
        List<BlogPost> apiPosts = jsonData
            .take(10)
            .map((post) => BlogPost.fromJson(post))
            .toList();

        // This combines the API posts with local posts
        return [...localPosts, ...apiPosts];
      } else {
        throw Exception('Failed to load posts');
      }
    } catch (e) {
      throw Exception('Error fetching posts: $e');
    }
  }

  static Future<BlogPost> createPost({
    required String title,
    required String body,
    required String author,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode({
          'title': title,
          'body': body,
          'userId': 1,
        }),
      );

      if (response.statusCode == 201) {
        Map<String, dynamic> jsonData = json.decode(response.body);
        jsonData['author'] = author;
        jsonData['id'] = DateTime.now().millisecondsSinceEpoch;

        BlogPost newPost = BlogPost.fromJson(jsonData);
        localPosts.insert(0, newPost); // Add to beginning of local posts
        return newPost;
      } else {
        throw Exception('Failed to create post');
      }
    } catch (e) {
      throw Exception('Error creating post: $e');
    }
  }
}