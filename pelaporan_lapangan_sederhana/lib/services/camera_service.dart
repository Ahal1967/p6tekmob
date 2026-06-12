// lib/services/camera_service.dart

import 'dart:io';
import 'package:image_picker/image_picker.dart';

class CameraService {
  final ImagePicker _picker = ImagePicker();

  /// Mengambil foto dari kamera perangkat.
  /// Mengembalikan File foto, atau null jika pengguna membatalkan.
  Future<File?> takePicture() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80, // kompresi agar tidak terlalu besar
        maxWidth: 1280,
        maxHeight: 960,
      );
      if (photo == null) return null;
      return File(photo.path);
    } catch (e) {
      throw Exception('Gagal mengakses kamera: $e');
    }
  }

  /// Memilih foto dari galeri perangkat.
  /// Mengembalikan File foto, atau null jika pengguna membatalkan.
  Future<File?> pickFromGallery() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1280,
        maxHeight: 960,
      );
      if (photo == null) return null;
      return File(photo.path);
    } catch (e) {
      throw Exception('Gagal mengakses galeri: $e');
    }
  }
}
