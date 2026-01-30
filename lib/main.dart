import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/bindings/file_list_binding.dart';
import 'features/file_history/view/file_list_screen.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: FileListBinding(),
      home: const FileHistoryScreen(),
    ),
  );
}
