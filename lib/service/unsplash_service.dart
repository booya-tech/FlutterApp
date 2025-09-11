import 'package:flutter_app/models/photo_model.dart';
import 'package:flutter_app/data/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'unsplash_service.g.dart';

@RestApi(baseUrl: 'https://api.unsplash.com/')
abstract class UnsplashService {
  factory UnsplashService(Dio dio) = _UnsplashService;

  @GET('photos/random')
  Future<List<PhotoModel>> getRandomPhotos(
    @Query('count') int count,
    @Query('client_id') String clientId,
  );

  @GET('photos')
  Future<List<PhotoModel>> getPhotos(
    @Query('per_page') int perPage,
    @Query('client_id') String clientId,
  );

  @GET('photos')
  Future<List<PhotoModel>> getPhotosPaginated(
    @Query('page') int page,
    @Query('per_page') int perPage,
    @Query('client_id') String clientId,
  );

  // Static method to create configured Dio instance for Unsplash
  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        contentType: "application/json",
        connectTimeout: Duration(seconds: 15), // Longer timeout for images
        receiveTimeout: Duration(seconds: 15),
        sendTimeout: Duration(seconds: 15),
      ),
    );

    // Add Authorization header with your API key
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add Authorization header to all requests
          options.headers['Authorization'] =
              'Client-ID ${KConstants.unsplashAccessKey}';
          handler.next(options);
        },
      ),
    );

    // Add logging (optional, but helpful for debugging)
    dio.interceptors.add(
      LogInterceptor(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );

    return dio;
  }
}
