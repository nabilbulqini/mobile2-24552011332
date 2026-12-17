import 'package:flutter/material.dart';

import '../data/matkul.dart';
import '../data/tugas.dart';

class FormTugasPage extends StatefulWidget {
  const FormTugasPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();

  bool get _adaPerubahan =>
      _judulCtrl.text.isNotEmpty || _deskripsiCtrl.text.isNotEmpty;

  @override
  void dispose() {
    _judulCtrl.dispose();
    _deskripsiCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    // Navigator.pop langsung tetap berjalan walaupun canPop: false.
    Navigator.pop(
      context,
      Tugas(
        judul: _judulCtrl.text.trim(),
        deskripsi: _deskripsiCtrl.text.trim(),
      ),
    );
  }

  void _batal() {
    if (_adaPerubahan) {
      _konfirmasiKeluar();
    } else {
      Navigator.pop(context);
    }
  }

  Future<void> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Batalkan form?'),
        content: const Text('Data yang sudah diisi akan hilang.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tetap isi'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ya, batalkan'),
          ),
        ],
      ),
    );
    if (keluar == true && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Tugas>(
      canPop: !_adaPerubahan,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _konfirmasiKeluar();
      },
      child: Scaffold(
        appBar: AppBar(title: Text('Tugas ${widget.matkul.kode}')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _judulCtrl,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Judul tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _deskripsiCtrl,
                onChanged: (_) => setState(() {}),
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi tugas',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _batal,
                      child: const Text('Batal'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _simpan,
                      child: const Text('Simpan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
