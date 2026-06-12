// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/form_laporan_screen.dart';
// lib/screens/form_laporan_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../models/laporan.dart';
import '../services/camera_service.dart';
import '../services/database_helper.dart';
import '../services/location_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PelaporanLapanganApp());
}

class PelaporanLapanganApp extends StatelessWidget {
  const PelaporanLapanganApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pelaporan Lapangan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        // Gaya kartu global
        cardTheme: CardThemeData(
          elevation: 2,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: const FormLaporanScreen(),
    );
  }
}
