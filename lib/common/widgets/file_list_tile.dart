import 'package:flutter/material.dart';
import 'package:flutter_doc_vault/data/models/file_list_model.dart';
import 'package:get/get.dart';
import '../../core/utils/file_size_utils.dart';
import '../../features/file_history/controller/file_list_controller.dart';
import '../../features/file_history/view/file_details_screen.dart';

class FileHistoryTile extends StatelessWidget {
  final FileListModel file;

  const FileHistoryTile({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FileHistoryController>();

    return ListTile(
      leading: const Icon(Icons.picture_as_pdf),
      title: Text(file.name),
      subtitle: Text(formatFileSize(file.size)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(
              file.isFavorite ? Icons.star : Icons.star_border,
            ),
            onPressed: () => controller.toggleFavorite(file),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => controller.deleteFile(file),
          ),
        ],
      ),
      onTap: () {
        Get.to(
              () => FileDetailsScreen(file: file),
        );
      },
    );
  }
}
