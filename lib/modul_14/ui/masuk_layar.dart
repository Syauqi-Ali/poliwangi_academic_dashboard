import 'package:material_ui/material_ui.dart';

/// Form masuk. Controller dimiliki pemanggil agar nama tetap terisi
/// setelah pengguna keluar.
class MasukLayar extends StatelessWidget {
  final TextEditingController nama;
  final TextEditingController sandi;
  final bool memuat;
  final String? pesan;
  final VoidCallback onMasuk;

  const MasukLayar({
    super.key,
    required this.nama,
    required this.sandi,
    required this.memuat,
    required this.pesan,
    required this.onMasuk,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masuk ke Tugas Kuliah')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: nama,
            decoration: const InputDecoration(labelText: 'Nama latihan'),
          ),
          TextField(
            controller: sandi,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Sandi latihan'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: memuat ? null : onMasuk,
            child: Text(memuat ? 'Memeriksa…' : 'Masuk'),
          ),
          if (pesan != null) Text(pesan!),
        ],
      ),
    );
  }
}
