class FileListModel {
  final String id;
  final String name;
  final String path;
  final int size;
  final DateTime createdAt;
  final String type;
  final bool isFavorite;

  FileListModel({
    required this.id,
    required this.name,
    required this.path,
    required this.size,
    required this.createdAt,
    required this.type,
    required this.isFavorite,
  });

  FileListModel copyWith({
    bool? isFavorite,
  }) {
    return FileListModel(
      id: id,
      name: name,
      path: path,
      size: size,
      createdAt: createdAt,
      type: type,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
