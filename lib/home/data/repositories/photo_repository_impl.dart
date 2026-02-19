import 'package:gallery/home/data/datasources/photo_remote_datasource.dart';
import 'package:gallery/home/domain/entities/photo_entity.dart';
import 'package:gallery/home/domain/repositories/photo_repository.dart';

class PhotoRepositoryImpl implements PhotoRepository {
  final PhotoRemoteDatasource _remoteDatasource;

  PhotoRepositoryImpl(this._remoteDatasource);

  @override
  Future<({List<PhotoEntity> photos, int totalItems})> getPhotos({
    required int page,
    required int itemsPerPage,
    bool? isNew,
    bool? isPopular,
  }) async {
    final response = await _remoteDatasource.getPhotos(
      page: page,
      itemsPerPage: itemsPerPage,
      isNew: isNew,
      isPopular: isPopular,
    );

    return (
      photos: response.photos.map((m) => m.toEntity()).toList(),
      totalItems: response.totalItems,
    );
  }

  @override
  Future<PhotoEntity> getPhotoById(int id) async {
    final model = await _remoteDatasource.getPhotoById(id);
    return model.toEntity();
  }
}
