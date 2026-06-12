// lib/services/location_service.dart

import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Mendapatkan posisi GPS saat ini.
  /// Melempar Exception jika layanan/izin tidak tersedia.
  static Future<Position> getCurrentPosition() async {
    // 1. Cek apakah layanan GPS aktif
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception(
        'Layanan lokasi/GPS tidak aktif.\n'
        'Aktifkan GPS di pengaturan perangkat Anda.',
      );
    }

    // 2. Cek izin akses lokasi
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception(
          'Izin akses lokasi ditolak.\n'
          'Berikan izin lokasi agar fitur ini dapat digunakan.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Izin lokasi ditolak secara permanen.\n'
        'Buka Pengaturan → Aplikasi → Izin untuk mengaktifkannya.',
      );
    }

    // 3. Ambil posisi GPS
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
