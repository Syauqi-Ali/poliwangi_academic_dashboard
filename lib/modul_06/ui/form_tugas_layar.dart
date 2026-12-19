import 'package:material_ui/material_ui.dart';

import '../model/tugas.dart';
import '../data/hasil_pilih.dart';
import 'widget/bagian_lampiran.dart';

/// Form tambah tugas. Menutup dirinya dengan [Tugas] baru saat disimpan,
/// atau dengan `null` jika dibatalkan.
class FormTugasLayar extends StatefulWidget {
  /// Pintu ke fitur perangkat. Jika `null`, bagian lampiran disembunyikan.
  final PerangkatLampiran? perangkat;

  const FormTugasLayar({super.key, this.perangkat});

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final _form = GlobalKey<FormState>();
  final _judul = TextEditingController();
  String? _lampiran;
  HasilPilih? _hasil;
  bool _memilih = false;

  @override
  void dispose() {
    _judul.dispose();
    super.dispose();
  }

  Future<void> _pilih(SumberLampiran sumber) async {
    setState(() {
      _memilih = true;
      _hasil = null;
    });
    HasilPilih hasil;
    try {
      hasil = await widget.perangkat!.pilih(sumber);
    } catch (_) {
      hasil = const Galat('Lampiran tidak dapat dipilih. Coba lagi.');
    }
    // Layar bisa tertutup selama pemilih terbuka.
    if (!mounted) return;
    setState(() {
      if (hasil is Berhasil) _lampiran = hasil.lampiran;
      _hasil = hasil;
      _memilih = false;
    });
  }

  void _bukaPengaturan() => widget.perangkat!.bukaPengaturan(_hasil!);

  void _hapusLampiran() {
    setState(() {
      _lampiran = null;
      _hasil = null;
    });
  }

  void _simpan() {
    if (_memilih || _form.currentState?.validate() != true) return;
    Navigator.of(context).pop(Tugas(_judul.text.trim(), lampiran: _lampiran));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah tugas')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Form(
              key: _form,
              child: TextFormField(
                controller: _judul,
                decoration: const InputDecoration(labelText: 'Judul tugas'),
                validator: (nilai) => galatJudul(nilai ?? ''),
              ),
            ),
            if (widget.perangkat != null)
              BagianLampiran(
                memilih: _memilih,
                lampiran: _lampiran,
                hasil: _hasil,
                onPilih: _pilih,
                onHapus: _hapusLampiran,
                onPengaturan: _bukaPengaturan,
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _memilih ? null : _simpan,
              child: const Text('Simpan'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
          ],
        ),
      ),
    );
  }
}
