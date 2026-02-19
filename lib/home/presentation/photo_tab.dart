import 'package:flutter/material.dart';
import 'package:gallery/core/error/app_exception.dart';
import 'package:gallery/core/network/api_constants.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/core/widgets/status_placeholder.dart';
import 'package:gallery/home/domain/entities/photo_entity.dart';
import 'package:gallery/home/domain/repositories/photo_repository.dart';
import 'package:gallery/home/presentation/photo_detail_screen.dart';
import 'package:gallery/home/presentation/widgets/photo_grid.dart';

class PhotoTab extends StatefulWidget {
  final PhotoRepository repository;
  final bool? isNew;
  final bool? isPopular;

  const PhotoTab({
    super.key,
    required this.repository,
    this.isNew,
    this.isPopular,
  });

  @override
  State<PhotoTab> createState() => _PhotoTabState();
}

class _PhotoTabState extends State<PhotoTab>
    with AutomaticKeepAliveClientMixin {
  final _photos = <PhotoEntity>[];
  int _page = 1;
  int _totalItems = 0;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  AppException? _error;

  bool get _hasMore => _photos.length < _totalItems;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch({bool more = false}) async {
    if (more && (_isLoadingMore || !_hasMore)) return;

    setState(() {
      if (more) {
        _isLoadingMore = true;
      } else {
        _isLoading = true;
        _error = null;
      }
    });

    try {
      final page = more ? _page + 1 : 1;
      final result = await widget.repository.getPhotos(
        page: page,
        itemsPerPage: ApiConstants.itemsPerPage,
        isNew: widget.isNew,
        isPopular: widget.isPopular,
      );
      if (!mounted) return;
      setState(() {
        if (!more) _photos.clear();
        _photos.addAll(result.photos);
        _totalItems = result.totalItems;
        _page = page;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } on AppException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _isLoading = false;
        _isLoadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = const AppException('Something went wrong');
        _isLoading = false;
        _isLoadingMore = false;
      });
    }
  }

  Future<void> _refresh() async {
    _photos.clear();
    await _fetch();
  }

  void _onPhotoTap(PhotoEntity photo) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PhotoDetailScreen(
          photo: photo,
          repository: widget.repository,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    if (_isLoading && _photos.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.main),
      );
    }

    if (_error != null && _photos.isEmpty) {
      return StatusPlaceholder(
        icon: _error!.isConnectionError
            ? Icons.wifi_off_rounded
            : Icons.error_outline,
        title: _error!.isConnectionError ? 'No Internet Connection' : 'Error',
        subtitle: _error!.isConnectionError
            ? 'Check your connection\nand try again.'
            : _error!.message,
        onRetry: _fetch,
      );
    }

    if (_photos.isEmpty) {
      return RefreshIndicator(
        color: AppColors.main,
        onRefresh: _refresh,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: constraints.maxHeight,
              child: const StatusPlaceholder(
                icon: Icons.no_photography_outlined,
                title: 'Sorry!',
                subtitle: 'There is no pictures.\nPleace come back later.',
              ),
            ),
          ),
        ),
      );
    }

    return PhotoGrid(
      photos: _photos,
      isLoadingMore: _isLoadingMore,
      hasMore: _hasMore,
      onLoadMore: () => _fetch(more: true),
      onPhotoTap: _onPhotoTap,
      onRefresh: _refresh,
    );
  }
}
