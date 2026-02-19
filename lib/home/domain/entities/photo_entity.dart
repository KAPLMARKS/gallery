class PhotoEntity {
  final int id;
  final String name;
  final String? description;
  final bool isNew;
  final bool isPopular;
  final String imageUrl;
  final String? userName;
  final DateTime? dateCreate;

  const PhotoEntity({
    required this.id,
    required this.name,
    this.description,
    required this.isNew,
    required this.isPopular,
    required this.imageUrl,
    this.userName,
    this.dateCreate,
  });
}
