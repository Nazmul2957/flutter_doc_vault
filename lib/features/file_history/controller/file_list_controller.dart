import 'dart:io';
import 'package:flutter_doc_vault/data/models/file_list_model.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:simplest_document_scanner/simplest_document_scanner.dart';
import 'dart:typed_data' show Uint8List;
import '../../../data/repositories/file_list_repository_interface.dart';
import 'package:permission_handler/permission_handler.dart';

class FileHistoryController extends GetxController {
  final FileHistoryRepository repository;

  FileHistoryController(this.repository);

  final RxList<FileListModel> _files = <FileListModel>[].obs;
  final RxString searchQuery = ''.obs;

  // Search list
  List<FileListModel> get files {
    if (searchQuery.value.isEmpty) return _files;
    return _files
        .where(
          (f) => f.name.toLowerCase().contains(searchQuery.value.toLowerCase()),
        )
        .toList();
  }

  //  Favorites
  List<FileListModel> get favorites =>
      _files.where((f) => f.isFavorite).toList();

  @override
  void onInit() {
    super.onInit();
    loadFiles();
    checkCameraPermission();
  }

  void loadFiles() {
    _files.assignAll(repository.getFiles());
  }

  void addFile(FileListModel file) {
    repository.addFile(file);
    _files.insert(0, file);
  }

  void toggleFavorite(FileListModel file) {
    final index = _files.indexWhere((e) => e.id == file.id);
    if (index == -1) return;

    final updated = file.copyWith(isFavorite: !file.isFavorite);
    repository.updateFile(updated);

    _files[index] = updated;
    _files.refresh();
  }

  Future<void> deleteFile(FileListModel file) async {
    final f = File(file.path);
    if (await f.exists()) {
      await f.delete();
    }

    repository.deleteFile(file.id);
    _files.removeWhere((e) => e.id == file.id);
  }

  void search(String value) {
    searchQuery.value = value;
  }

  ///  Scan & save
  Future<void> scanAndSavePdf() async {
    try {
      final ScannedDocument? result =
          await SimplestDocumentScanner.scanDocuments(
            options: const DocumentScannerOptions(
              returnPdf: true,
              returnJpegs: false,
              allowGalleryImport: true,
            ),
          );

      if (result == null || result.pdfBytes == null) return;

      final file = await savePdf(result.pdfBytes!);
      final stat = await file.stat();

      final model = FileListModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: file.path.split('/').last,
        path: file.path,
        size: stat.size,
        createdAt: DateTime.now(),
        type: 'pdf',
        isFavorite: false,
      );

      addFile(model);
    } catch (e) {
      Get.snackbar('Scan Failed', e.toString());
      print("sdsddadasd${e.toString()}");
    }
  }

  ///  Save PDF to app directory
  Future<File> savePdf(Uint8List bytes) async {
    final dir = await getApplicationDocumentsDirectory();
    final fileName = 'scan_${DateTime.now().millisecondsSinceEpoch}.pdf';
    final file = File('${dir.path}/$fileName');

    // Convert  standard Dart Uint8List
    final standardBytes = Uint8List.fromList(bytes);

    return file.writeAsBytes(standardBytes, flush: true);
  }

  Future<void> checkCameraPermission() async {
    if (!await Permission.camera.request().isGranted) {
      Get.snackbar('Error', 'Camera permission is required');
      return;
    }
  }
}
