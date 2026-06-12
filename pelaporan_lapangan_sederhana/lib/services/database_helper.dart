// lib/services/database_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/laporan.dart';

class DatabaseHelper {
  static DatabaseHelper? _instance;
  static Database? _database;

  // Singleton pattern agar hanya ada satu instance
  DatabaseHelper._internal();
  factory DatabaseHelper() {
    _instance ??= DatabaseHelper._internal();
    return _instance!;
  }

  /// Mendapatkan atau menginisialisasi database
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'pelaporan_lapangan.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  /// Membuat tabel saat database pertama kali dibuat
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE laporan (
        id        INTEGER PRIMARY KEY AUTOINCREMENT,
        judul     TEXT    NOT NULL,
        deskripsi TEXT    NOT NULL,
        latitude  REAL    NOT NULL,
        longitude REAL    NOT NULL,
        foto_path TEXT,
        tanggal   TEXT    NOT NULL
      )
    ''');
  }

  // ─────────────────────────────────────────────
  // CRUD Operations
  // ─────────────────────────────────────────────

  /// Menyimpan laporan baru ke database
  Future<int> insertLaporan(Laporan laporan) async {
    final db = await database;
    return await db.insert(
      'laporan',
      laporan.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Mengambil semua laporan dari database (terbaru dulu)
  Future<List<Laporan>> getAllLaporan() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'laporan',
      orderBy: 'id DESC',
    );
    return maps.map((map) => Laporan.fromMap(map)).toList();
  }

  /// Menghapus laporan berdasarkan id
  Future<int> deleteLaporan(int id) async {
    final db = await database;
    return await db.delete(
      'laporan',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
