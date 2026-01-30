import '../models/file_list_model.dart';

abstract class FileHistoryRepository {
  List<FileListModel> getFiles();
  void addFile(FileListModel file);
  void updateFile(FileListModel file);
  void deleteFile(String id);
}
