import 'dart:convert';

import 'tugas.dart';

/// Tugas beserta ID. ID diperlukan agar pembaruan dan penghapusan menemukan
/// item yang tepat meskipun dua judul sama.
class RekamanTugas {
  final int id;
  final Tugas tugas;

  const RekamanTugas(this.id, this.tugas);

  factory RekamanTugas.dariJson(Map<String, dynamic> json) => RekamanTugas(
    json['id'] as int,
    Tugas(
      json['judul'] as String,
      selesai: json['selesai'] as bool,
      lampiran: json['lampiran'] as String?,
    ),
  );

  Map<String, dynamic> keJson() => {'id': id, ...dataTugas(tugas)};
}

/// Bentuk JSON sebuah [Tugas] tanpa ID, dipakai sebagai isi permintaan.
Map<String, dynamic> dataTugas(Tugas tugas) => {
  'judul': tugas.judul,
  'selesai': tugas.selesai,
  'lampiran': tugas.lampiran,
};

/// Mengubah teks JSON berisi larik menjadi daftar [RekamanTugas].
List<RekamanTugas> dekodeDaftar(String data) => [
  for (final entri in jsonDecode(data) as List<dynamic>)
    RekamanTugas.dariJson(entri as Map<String, dynamic>),
];
