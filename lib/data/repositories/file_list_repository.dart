import 'package:flutter_doc_vault/data/models/file_list_model.dart';
import '../../core/file_storage/file_list_storage.dart';
import 'file_list_repository_interface.dart';

class FileListRepositoryImpl implements FileHistoryRepository {
  final FileListStorage storage;

  FileListRepositoryImpl(this.storage);

  @override
  void addFile(FileListModel file) {
    storage.save(file);
  }

  @override
  void deleteFile(String id) {
    storage.delete(id);
  }

  @override
  List<FileListModel> getFiles() {
    return storage.readAll();
  }

  @override
  void updateFile(FileListModel file) {
    storage.save(file);
  }
}
