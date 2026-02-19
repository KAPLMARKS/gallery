import 'package:gallery/home/domain/entities/photo_entity.dart';

abstract class PhotoRepository {
  Future<({List<PhotoEntity> photos, int totalItems})> getPhotos({
    required int page,
    required int itemsPerPage,
    bool? isNew,
    bool? isPopular,
  });

  Future<PhotoEntity> getPhotoById(int id);
}
