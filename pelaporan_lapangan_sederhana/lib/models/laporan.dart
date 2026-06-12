// lib/models/laporan.dart

class Laporan {
  final int? id;
  final String judul;
  final String deskripsi;
  final double latitude;
  final double longitude;
  final String? fotoPath;
  final String tanggal;

  Laporan({
    this.id,
    required this.judul,
    required this.deskripsi,
    required this.latitude,
    required this.longitude,
    this.fotoPath,
    required this.tanggal,
  });

  /// Konversi dari Map (hasil query SQLite) ke objek Laporan
  factory Laporan.fromMap(Map<String, dynamic> map) {
    return Laporan(
      id: map['id'] as int?,
      judul: map['judul'] as String,
      deskripsi: map['deskripsi'] as String,
      latitude: map['latitude'] as double,
      longitude: map['longitude'] as double,
      fotoPath: map['foto_path'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  /// Konversi objek Laporan ke Map untuk disimpan ke SQLite
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'judul': judul,
      'deskripsi': deskripsi,
      'latitude': latitude,
      'longitude': longitude,
      'foto_path': fotoPath,
      'tanggal': tanggal,
    };
  }
}
