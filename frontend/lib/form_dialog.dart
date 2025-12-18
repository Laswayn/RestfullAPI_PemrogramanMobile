import 'package:flutter/material.dart';
import 'model.dart';

class FormDialog extends StatefulWidget {
  final Mahasiswa? mhs; // null = tambah
  const FormDialog({super.key, this.mhs});

  @override
  State<FormDialog> createState() => _FormDialogState();
}

class _FormDialogState extends State<FormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nimC = TextEditingController();
  final _namaC = TextEditingController();
  final _jurusanC = TextEditingController();
  final _fakultasC = TextEditingController();
  final _alamatC = TextEditingController();
  final _telpC = TextEditingController();
  final _emailC = TextEditingController();
  final _tglC = TextEditingController();

  @override
  void initState() {
    super.initState();
    final m = widget.mhs;
    _nimC.text = m?.nim ?? '';
    _namaC.text = m?.nama ?? '';
    _jurusanC.text = m?.jurusan ?? '';
    _fakultasC.text = m?.fakultas ?? '';
    _alamatC.text = m?.alamat ?? '';
    _telpC.text = m?.telp ?? '';
    _emailC.text = m?.email ?? '';
    _tglC.text = m?.tglLahir ?? '';
  }

  @override
  void dispose() {
    _nimC.dispose();
    _namaC.dispose();
    _jurusanC.dispose();
    _fakultasC.dispose();
    _alamatC.dispose();
    _telpC.dispose();
    _emailC.dispose();
    _tglC.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _tglC.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.mhs != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nimC,
                readOnly: isEdit,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (v) => v!.isEmpty ? 'wajib' : null,
              ),
              TextFormField(
                controller: _namaC,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) => v!.isEmpty ? 'wajib' : null,
              ),
              TextFormField(
                controller: _jurusanC,
                decoration: const InputDecoration(labelText: 'Jurusan'),
                validator: (v) => v!.isEmpty ? 'wajib' : null,
              ),
              TextFormField(
                controller: _fakultasC,
                decoration: const InputDecoration(labelText: 'Fakultas'),
                validator: (v) => v!.isEmpty ? 'wajib' : null,
              ),
              TextFormField(
                controller: _alamatC,
                decoration: const InputDecoration(labelText: 'Alamat'),
                maxLines: 2,
              ),
              TextFormField(
                controller: _telpC,
                decoration: const InputDecoration(labelText: 'No. Telp'),
              ),
              TextFormField(
                controller: _emailC,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextFormField(
                controller: _tglC,
                decoration: InputDecoration(
                  labelText: 'Tgl Lahir (YYYY-MM-DD)',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: _pickDate,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: Navigator.of(context).pop,
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final data = Mahasiswa(
                nim: _nimC.text.trim(),
                nama: _namaC.text.trim(),
                jurusan: _jurusanC.text.trim(),
                fakultas: _fakultasC.text.trim(),
                alamat: _alamatC.text.trim(),
                telp: _telpC.text.trim(),
                email: _emailC.text.trim(),
                tglLahir: _tglC.text.trim(),
              );
              Navigator.of(context).pop(data); // kirim ke parent
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}