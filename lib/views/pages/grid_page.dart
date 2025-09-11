import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/data/constants.dart';
import 'package:flutter_app/models/photo_model.dart';
import 'package:flutter_app/service/unsplash_service.dart';
import 'package:flutter_app/views/pages/app_loading_page.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class GridPage extends StatefulWidget {
  GridPage({Key? key}) : super(key: key);

  @override
  _GridPageState createState() => _GridPageState();
}

class _GridPageState extends State<GridPage> {
  late Future<List<PhotoModel>> _photosFuture;
  late UnsplashService _unsplashService;
  late RefreshController _refreshController;

  List<PhotoModel> _photos = []; // Store all photos
  int _currentPage = 1; // Track current page
  bool _isLoadingMore = false; // Track loading state
  bool _hasMoreData = true; // Track if more data available
  static const int _itemsPerPage = 10; // Number of photos per page

  @override
  void initState() {
    super.initState();
    _unsplashService = UnsplashService(UnsplashService.createDio());
    _photosFuture = _fetchPhotos();
    // Initialize the refresh controller
    _refreshController = RefreshController(initialRefresh: false);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  Future<List<PhotoModel>> _fetchPhotos() async {
    try {
      _currentPage = 1;
      final photos = await _unsplashService.getPhotosPaginated(
        _currentPage,
        _itemsPerPage,
        KConstants.unsplashAccessKey,
      );
      _photos = photos;
      return photos;
    } catch (e) {
      throw Exception("Failed to load photos: $e");
    }
  }

  Future<void> _fetchPhotosMore() async {
    // If loading OR no more data -> return
    if (_isLoadingMore || !_hasMoreData) return;

    setState(() {
      _isLoadingMore = true;
    });

    try {
      _currentPage++;
      final newPhotos = await _unsplashService.getPhotosPaginated(
        _currentPage,
        _itemsPerPage,
        KConstants.unsplashAccessKey,
      );

      setState(() {
        _photos.addAll(newPhotos); // append new photos
        _isLoadingMore = false;

        if (newPhotos.length < _itemsPerPage) {
          // if true => end of data
          _hasMoreData = false;
        }
      });

      _refreshController.loadComplete(); // Tell refresh controller we're done
    } catch (e) {
      setState(() {
        _currentPage--;
        _isLoadingMore = false;
      });

      _refreshController.loadFailed(); // Tell refresh controller we failed
    }
  }

  void _retryFetch() {
    setState(() {
      _photosFuture = _fetchPhotos();
    });
  }

  void _onRefresh() async {
    try {
      _currentPage = 1;
      _hasMoreData = true;

      // Fetch new photos
      final newPhotos = await _unsplashService.getPhotosPaginated(
        1,
        _itemsPerPage,
        KConstants.unsplashAccessKey,
      );
      // Update the UI
      setState(() {
        _photos = newPhotos;
        _photosFuture = Future.value(newPhotos);
      });
      // Complete the refresh
      _refreshController.refreshCompleted();
    } catch (e) {
      _refreshController.refreshFailed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grid Layout'), centerTitle: true),
      body: _body(),
    );
  }

  Widget _body() {
    Widget widget;
    return FutureBuilder<List<PhotoModel>>(
      future: _photosFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          widget = AppLoadingPage();
        } else if (snapshot.hasError) {
          widget = _errorWidget(snapshot.error.toString());
        } else if (snapshot.hasData) {
          widget = _photoGrid(_photos);
        } else {
          widget = _errorWidget('No photos available');
        }
        return widget;
      },
    );
  }

  Widget _errorWidget(String error) {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          const Text('Failed to load photos'),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _retryFetch, child: const Text('Retry')),
        ],
      ),
    );
  }

  Widget _photoGrid(List<PhotoModel> photos) {
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      onLoading: _fetchPhotosMore,
      enablePullDown: true,
      enablePullUp: _hasMoreData,
      // header: const WaterDropHeader(), // iOS-style header
      // footer: CustomFooter(
      //   builder: (context, mode) {
      //     Widget body;
      //     if (mode == LoadStatus.idle) {
      //       body = const Text('Pull up to load more');
      //     } else if (mode == LoadStatus.loading) {
      //       body = CircularProgressIndicator();
      //     } else if (mode == LoadStatus.failed) {
      //       body = const Text('Load failed! Please retry.');
      //     } else if (mode == LoadStatus.canLoading) {
      //       body = const Text('Release to load more');
      //     } else {
      //       body = const Text('No more photos');
      //     }
      //     return Container(height: 55.0, child: body);
      //   },
      // ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: StaggeredGrid.count(
            crossAxisCount: 2, // 2 columns
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: _photos
                .map(
                  (photo) => StaggeredGridTile.fit(
                    crossAxisCellCount: 1,
                    child: _photoCard(photo),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _photoCard(PhotoModel photo) {
    double aspectRatio = photo.width / photo.height;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: aspectRatio,
            child: CachedNetworkImage(
              imageUrl: photo.urls.regular,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 200,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (context, url, error) => Container(
                height: 200,
                color: Colors.grey[300],
                child: const Icon(Icons.error),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  photo.description ?? 'Untitled',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'By: ${photo.user.name}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
