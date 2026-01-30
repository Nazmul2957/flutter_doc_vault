import '../../data/models/file_list_model.dart';

class FileListStorage {
  final Map<String, FileListModel> _cache = {};

  List<FileListModel> readAll() {
    return _cache.values.toList();
  }

  void save(FileListModel file) {
    _cache[file.id] = file;
  }

  void delete(String id) {
    _cache.remove(id);
  }
}
