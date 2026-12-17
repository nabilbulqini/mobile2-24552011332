import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../data/matkul.dart';
import '../data/tugas.dart';

class DetailMatkulPage extends StatefulWidget {
  const DetailMatkulPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<DetailMatkulPage> createState() => _DetailMatkulPageState();
}

class _DetailMatkulPageState extends State<DetailMatkulPage> {
  final List<Tugas> _daftarTugas = [];

  Future<void> _tambahTugas() async {
    final hasil = await Navigator.pushNamed<Tugas>(
      context,
      AppRoutes.form,
      arguments: widget.matkul,
    );
    if (hasil == null || !mounted) return;

    setState(() => _daftarTugas.add(hasil));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Tugas "${hasil.judul}" ditambahkan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;

    return Scaffold(
      appBar: AppBar(title: Text(mk.kode)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        icon: const Icon(Icons.add),
        label: const Text('Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(mk.nama, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('${mk.dosen} · ${mk.sks} SKS'),
          const Divider(height: 32),
          Text('Tugas', style: Theme.of(context).textTheme.titleMedium),
          if (_daftarTugas.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Belum ada tugas untuk mata kuliah ini.'),
            ),
          for (final t in _daftarTugas)
            Card(
              child: ListTile(
                leading: const Icon(Icons.assignment_outlined),
                title: Text(t.judul),
                subtitle: Text(t.deskripsi.isEmpty ? '-' : t.deskripsi),
              ),
            ),
        ],
      ),
    );
  }
}
