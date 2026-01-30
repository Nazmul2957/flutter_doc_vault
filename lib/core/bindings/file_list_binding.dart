import 'package:get/get.dart';

import '../../data/repositories/file_list_repository.dart';
import '../../data/repositories/file_list_repository_interface.dart';
import '../../features/file_history/controller/file_list_controller.dart';
import '../file_storage/file_list_storage.dart';

class FileListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FileListStorage>(() => FileListStorage());
    Get.lazyPut<FileHistoryRepository>(
      () => FileListRepositoryImpl(Get.find()),
    );
    Get.lazyPut<FileHistoryController>(() => FileHistoryController(Get.find()));
  }
}
