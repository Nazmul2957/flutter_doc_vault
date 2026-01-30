import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/file_list_tile.dart';
import '../controller/file_list_controller.dart';

class FileHistoryScreen extends GetView<FileHistoryController> {
  const FileHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('File History'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: controller.search,
              decoration: const InputDecoration(
                hintText: 'Search files',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
      body: Obx(
            () => ListView.builder(
          itemCount: controller.files.length,
          itemBuilder: (_, index) {
            return FileHistoryTile(
              file: controller.files[index],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          controller.scanAndSavePdf();
         // await Get.find<FileHistoryController>().scanAndSavePdf(context);
        },
        child: const Icon(Icons.document_scanner),
      ),
    );
  }


}
