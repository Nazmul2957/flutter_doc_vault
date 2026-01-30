import 'package:flutter/material.dart';
import 'package:flutter_doc_vault/data/models/file_list_model.dart';

import '../../../core/utils/file_size_utils.dart';

class FileDetailsScreen extends StatelessWidget {
  final FileListModel file;

  const FileDetailsScreen({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('File Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${file.name}'),
            Text('Type: ${file.type}'),
            Text('Size: ${formatFileSize(file.size)}'),
            Text('Date: ${file.createdAt}'),
            Text('Path: ${file.path}'),
          ],
        ),
      ),
    );
  }
}
