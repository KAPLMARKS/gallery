import 'package:gallery/core/error/app_exception.dart';
import 'package:gallery/core/network/api_constants.dart';
import 'package:gallery/core/network/dio_client.dart';
import 'package:gallery/home/data/models/photo_model.dart';

class PhotoRemoteDatasource {
  final DioClient _client;

  PhotoRemoteDatasource(this._client);

  Future<PhotosResponse> getPhotos({
    required int page,
    required int itemsPerPage,
    bool? isNew,
    bool? isPopular,
  }) =>
      apiGuard(() async {
        final queryParams = <String, dynamic>{
          'page': page,
          'itemsPerPage': itemsPerPage,
        };
        if (isNew != null) queryParams['new'] = isNew;
        if (isPopular != null) queryParams['popular'] = isPopular;

        final response = await _client.dio.get(
          ApiConstants.photosEndpoint,
          queryParameters: queryParams,
        );

        return PhotosResponse.fromJson(response.data as Map<String, dynamic>);
      });

  Future<PhotoModel> getPhotoById(int id) => apiGuard(() async {
        final response =
            await _client.dio.get('${ApiConstants.photosEndpoint}/$id');
        return PhotoModel.fromJson(response.data as Map<String, dynamic>);
      });
}
