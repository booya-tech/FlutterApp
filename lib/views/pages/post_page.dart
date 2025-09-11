import 'package:flutter/material.dart';
import 'package:flutter_app/models/post_model.dart';
import 'package:flutter_app/service/api_service.dart';
import 'package:flutter_app/views/pages/app_loading_page.dart';
import 'package:dio/dio.dart';

class PostPage extends StatefulWidget {
  const PostPage({Key? key}) : super(key: key);

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  late Future<List<PostModel>> _postsFuture;
  late ApiService _apiService;

  @override
  void initState() {
    super.initState();
    _apiService = ApiService(ApiService.createDio());
    _postsFuture = _fetchPostsWithErrorHandling(_apiService);
  }

  void _retryFetch() {
    setState(() {
      _postsFuture = _fetchPostsWithErrorHandling(_apiService);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Posts / Retrofit'),
        centerTitle: true,
      ),
      body: _body(),
    );
  }

  FutureBuilder _body() {
    return FutureBuilder(
      future: _postsFuture, 
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return AppLoadingPage();
        } else if (snapshot.hasError) {
          return _errorWidget(snapshot.error.toString());
        } else if (snapshot.hasData) {
          final List<PostModel> posts = snapshot.data!;
          return _posts(posts);
        } else {
          return _errorWidget('No data available');
        }
      },
    );
  }

  Future<List<PostModel>> _fetchPostsWithErrorHandling(ApiService apiService) async {
    try {
      final posts = await apiService.getPosts();
      return posts;
    } on DioException catch (e) {
      // Handle Dio-specific errors
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw Exception('TimeoutException: Request timed out');
        case DioExceptionType.connectionError:
          throw Exception('NetworkException: No internet connection');
        case DioExceptionType.badResponse:
          final statusCode = e.response?.statusCode;
          throw Exception('Server Error $statusCode: ${e.response?.statusMessage}');
        case DioExceptionType.cancel:
          throw Exception('Request was cancelled');
        default:
          throw Exception('Network error: ${e.message}');
      }
    } catch (e) {
      // Handle other types of errors
      throw Exception('Unexpected error: ${e.toString()}');
    }
  }

  Widget _errorWidget(String errorMessage) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getErrorMessage(errorMessage),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _retryFetch,
              icon: Icon(Icons.refresh),
              label: Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  String _getErrorMessage(String error) {
    if (error.contains('SocketException') || error.contains('NetworkException')) {
      return 'Please check your internet connection and try again.';
    } else if (error.contains('TimeoutException')) {
      return 'Request timed out. Please try again.';
    } else if (error.contains('FormatException')) {
      return 'Invalid data format received from server.';
    } else if (error.contains('500')) {
      return 'Server error. Please try again later.';
    } else if (error.contains('404')) {
      return 'Requested resource not found.';
    } else {
      return 'Unable to load posts. Please try again.';
    }
  }

  Widget _posts(List<PostModel> posts) {
    return ListView.builder(itemCount: posts.length, itemBuilder: (context, index) {
      return Container(
        margin: EdgeInsets.all(16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              posts[index].title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10,),
            Text(
              posts[index].body
            )
          ],
        ),
      );
    },);
  }
}