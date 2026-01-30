String formatFileSize(int bytes) {
  final kb = bytes / 1024;
  final mb = kb / 1024;

  if (mb >= 1) {
    return '${mb.toStringAsFixed(2)} MB';
  } else {
    return '${kb.toStringAsFixed(2)} KB';
  }
}
