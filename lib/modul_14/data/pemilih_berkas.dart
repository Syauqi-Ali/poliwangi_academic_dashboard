import 'package:file_picker/file_picker.dart';

import 'hasil_pilih.dart';

/// Membuka pemilih berkas sistem dan mengembalikan nama berkas.
Future<HasilPilih> pilihBerkas() async {
  try {
    final berkas = await FilePicker.pickFile();
    return berkas == null ? const Dibatalkan() : Berhasil(berkas.name);
  } catch (galat) {
    return Galat('Berkas tidak dapat dipilih: $galat');
  }
}
