import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gallery/core/theme/app_colors.dart';
import 'package:gallery/core/theme/app_fonts.dart';
import 'package:gallery/home/domain/entities/photo_entity.dart';
import 'package:gallery/home/domain/repositories/photo_repository.dart';
import 'package:intl/intl.dart';

const _defaultDescription =
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod '
    'tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim '
    'veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea '
    'commodo consequat. Duis aute irure dolor in reprehenderit in voluptate '
    'velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint '
    'occaecat cupidatat non proident, sunt in culpa qui officia deserunt '
    'mollit anim id est laborum.';

const _defaultDate = '23.08.2022';

class PhotoDetailScreen extends StatefulWidget {
  final PhotoEntity photo;
  final PhotoRepository repository;

  const PhotoDetailScreen({
    super.key,
    required this.photo,
    required this.repository,
  });

  @override
  State<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends State<PhotoDetailScreen> {
  late PhotoEntity _photo;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _photo = widget.photo;
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    try {
      final detailed = await widget.repository.getPhotoById(_photo.id);
      if (!mounted) return;
      setState(() {
        _photo = detailed;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: TextButton.icon(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_ios_sharp,
            color: AppColors.galleryBlue,
            size: 16,
          ),
          label: Text(
            'Back',
            style: AppFonts.body.copyWith(
              color: AppColors.galleryBlue,
              fontSize: 17,
              letterSpacing: 0,
            ),
          ),
        ),
        leadingWidth: 100,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Edit',
              style: AppFonts.body.copyWith(
                color: AppColors.main,
                fontSize: 17,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.main),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 4 / 3,
                    child: CachedNetworkImage(
                      imageUrl: _photo.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      placeholder: (_, _) =>
                          Container(color: AppColors.greyLight),
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.greyLight,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          size: 48,
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _photo.name.isNotEmpty ? _photo.name : 'Image Name',
                          style: AppFonts.robotoRegular22.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _photo.userName ?? 'User Name',
                              style: AppFonts.robotoRegular16.copyWith(
                                color: AppColors.grey,
                              ),
                            ),
                            Text(
                              _photo.dateCreate != null
                                  ? DateFormat('dd.MM.yyyy')
                                      .format(_photo.dateCreate!)
                                  : _defaultDate,
                              style: AppFonts.robotoRegular16.copyWith(
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          (_photo.description != null &&
                                  _photo.description!.isNotEmpty)
                              ? _photo.description!
                              : _defaultDescription,
                          style: AppFonts.robotoRegular16.copyWith(
                            color: AppColors.black,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
