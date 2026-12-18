import 'package:image_picker/image_picker.dart';

/// Service akses kamera dan galeri perangkat.
class KameraService {
  final ImagePicker _picker = ImagePicker();

  static const double lebarMaksimum = 1600;
  static const int _kualitasGambar = 85;

  /// Mengambil foto baru dari kamera perangkat.
  Future<String?> ambilDariKamera() async {
    final XFile? hasil = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: lebarMaksimum,
      imageQuality: _kualitasGambar,
    );
    return hasil?.path;
  }

  /// Memilih foto yang sudah ada dari galeri perangkat.
  Future<String?> pilihDariGaleri() async {
    final XFile? hasil = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: lebarMaksimum,
      imageQuality: _kualitasGambar,
    );
    return hasil?.path;
  }
}
