import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/home/domain/entities/photo_entity.dart';

class PhotoGrid extends StatelessWidget {
  final List<PhotoEntity> photos;
  final bool isLoadingMore;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final ValueChanged<PhotoEntity> onPhotoTap;
  final Future<void> Function() onRefresh;

  const PhotoGrid({
    super.key,
    required this.photos,
    required this.isLoadingMore,
    required this.hasMore,
    required this.onLoadMore,
    required this.onPhotoTap,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.main,
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index >= photos.length - 2 && hasMore && !isLoadingMore) {
                    WidgetsBinding.instance
                        .addPostFrameCallback((_) => onLoadMore());
                  }
                  return _PhotoTile(
                    photo: photos[index],
                    onTap: () => onPhotoTap(photos[index]),
                  );
                },
                childCount: photos.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
            ),
          ),
          if (isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(color: AppColors.main, strokeWidth: 2),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  final PhotoEntity photo;
  final VoidCallback onTap;

  const _PhotoTile({required this.photo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: photo.imageUrl,
          fit: BoxFit.cover,
          placeholder: (_, _) => Container(color: AppColors.greyLight),
          errorWidget: (_, _, _) => Container(
            color: AppColors.greyLight,
            child: const Icon(
              Icons.broken_image_outlined,
              color: AppColors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
