import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import 'hasil_pilih.dart';

/// Membuka galeri dan mengembalikan nama berkas foto.
///
/// Galeri memakai pemilih sistem, jadi penolakan jarang terjadi. Kode galat
/// `*_access_denied` dari plugin dipetakan ke [DitolakPermanen] karena iOS
/// tidak menampilkan dialog izin untuk kedua kalinya.
Future<HasilPilih> pilihFoto() async {
  try {
    final foto = await ImagePicker().pickImage(source: ImageSource.gallery);
    return foto == null ? const Dibatalkan() : Berhasil(foto.name);
  } on PlatformException catch (galat) {
    if (galat.code.endsWith('_access_denied')) return const DitolakPermanen();
    return Galat(galat.message ?? 'Foto tidak dapat dipilih.');
  }
}
