import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

/// Data Transfer Object: bentuk tugas pada kontrak API, bukan model domain.
/// Perubahan format JSON API ditangani di DTO agar model `Tugas` tetap dapat digunakan.
class TugasDto {
  final int? id;
  final String judul;
  final bool selesai;
  final String? lampiran;

  const TugasDto({
    this.id,
    required this.judul,
    required this.selesai,
    this.lampiran,
  });

  factory TugasDto.dariJson(Map<String, dynamic> json) => TugasDto(
    id: json['id'] as int?,
    judul: json['judul'] as String,
    selesai: json['selesai'] as bool,
    lampiran: json['lampiran'] as String?,
  );

  factory TugasDto.dariRekaman(RekamanTugas r) => TugasDto(
    id: r.id,
    judul: r.tugas.judul,
    selesai: r.tugas.selesai,
    lampiran: r.tugas.lampiran,
  );

  factory TugasDto.dariTugas(Tugas t) =>
      TugasDto(judul: t.judul, selesai: t.selesai, lampiran: t.lampiran);

  /// Isi permintaan POST dan PUT. ID tidak ikut, karena ada di alamat.
  Map<String, dynamic> keJson() => {
    'judul': judul,
    'selesai': selesai,
    'lampiran': lampiran,
  };

  RekamanTugas keRekaman() =>
      RekamanTugas(id!, Tugas(judul, selesai: selesai, lampiran: lampiran));
}

/// Kontrak halaman dari server: `{isi, halaman, batas, total}`.
class HalamanDto {
  final List<TugasDto> isi;
  final int halaman;
  final int batas;
  final int total;

  const HalamanDto(this.isi, this.halaman, this.batas, this.total);

  factory HalamanDto.dariJson(Map<String, dynamic> json) => HalamanDto(
    [
      for (final e in json['isi'] as List<dynamic>)
        TugasDto.dariJson(e as Map<String, dynamic>),
    ],
    json['halaman'] as int,
    json['batas'] as int,
    json['total'] as int,
  );

  bool get adaLagi => halaman * batas < total;
}
