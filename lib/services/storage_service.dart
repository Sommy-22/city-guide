import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadFileBytes(String path, Uint8List bytes) async {
    final ref = _storage.ref().child(path);
    final task = await ref.putData(bytes,   SettableMetadata(contentType: 'image/jpeg'),);
    final url = await task.ref.getDownloadURL();
    return url;
  }

  Future<String> uploadFileFromUrl(String path, String url) async {
    // For simplicity, not implemented: recommended to download bytes locally then upload
    throw UnimplementedError('uploadFileFromUrl not implemented, use uploadFileBytes');
  }
}
