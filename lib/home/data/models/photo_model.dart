import 'package:gallery/core/network/api_constants.dart';
import 'package:gallery/home/domain/entities/photo_entity.dart';

class PhotoModel {
  final int id;
  final String name;
  final String? description;
  final bool isNew;
  final bool isPopular;
  final String? filePath;
  final String? userName;
  final DateTime? dateCreate;

  const PhotoModel({
    required this.id,
    required this.name,
    this.description,
    required this.isNew,
    required this.isPopular,
    this.filePath,
    this.userName,
    this.dateCreate,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    final file = json['file'] as Map<String, dynamic>?;
    final user = json['user'] as Map<String, dynamic>?;

    return PhotoModel(
      id: (json['id'] is int) ? json['id'] as int : 0,
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      isNew: json['new'] == true,
      isPopular: json['popular'] == true,
      filePath: file?['path']?.toString(),
      userName: user?['displayName']?.toString(),
      dateCreate: json['dateCreate'] != null
          ? DateTime.tryParse(json['dateCreate'].toString())
          : null,
    );
  }

  PhotoEntity toEntity() {
    return PhotoEntity(
      id: id,
      name: name,
      description: description,
      isNew: isNew,
      isPopular: isPopular,
      imageUrl: filePath != null
          ? '${ApiConstants.baseUrl}/uploads/$filePath'
          : '',
      userName: userName,
      dateCreate: dateCreate,
    );
  }
}

class PhotosResponse {
  final List<PhotoModel> photos;
  final int totalItems;

  const PhotosResponse({required this.photos, required this.totalItems});

  factory PhotosResponse.fromJson(Map<String, dynamic> json) {
    final members = json['hydra:member'] as List<dynamic>? ?? [];
    return PhotosResponse(
      photos: members
          .map((e) => PhotoModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalItems: json['hydra:totalItems'] as int? ?? 0,
    );
  }
}
