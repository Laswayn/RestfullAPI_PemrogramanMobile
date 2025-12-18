import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'model.dart';
import 'form_dialog.dart';

class SimpleScreen extends StatefulWidget {
  const SimpleScreen({super.key});

  @override
  State<SimpleScreen> createState() => _SimpleScreenState();
}

class _SimpleScreenState extends State<SimpleScreen> {
  final String baseUrl = 'http://127.0.0.1:5000'; // ganti IP komputer
  List<Mahasiswa> _list = [];

  Future<void> _fetch() async {
    final resp = await http.get(Uri.parse('$baseUrl/api/mahasiswa'));
    if (resp.statusCode == 200) {
      final List body = jsonDecode(resp.body);
      setState(() => _list = body.map((e) => Mahasiswa.fromJson(e)).toList());
    }
  }

  Future<void> _delete(String nim) async {
    await http.delete(Uri.parse('$baseUrl/api/mahasiswa/$nim'));
    _fetch();
  }

  Future<void> _tambah() async {
    final baru = await showDialog<Mahasiswa>(
      context: context,
      builder: (_) => const FormDialog(), // mode tambah
    );
    if (baru == null) return;
    await http.post(
      Uri.parse('$baseUrl/api/mahasiswa'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(baru.toJson()),
    );
    _fetch();
  }

  Future<void> _edit(Mahasiswa lama) async {
    final baru = await showDialog<Mahasiswa>(
      context: context,
      builder: (_) => FormDialog(mhs: lama), // mode edit
    );
    if (baru == null) return;
    final resp = await http.put(
      Uri.parse('$baseUrl/api/mahasiswa/${lama.nim}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(baru.toJson()),
    );
    if (resp.statusCode == 200) {
      _fetch();
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Gagal update')));
    }
  }

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Mahasiswa')),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambah,
        child: const Icon(Icons.add),
      ),
      body: _list.isEmpty
          ? const Center(child: Text('Kosong'))
          : ListView.builder(
              itemCount: _list.length,
              itemBuilder: (_, i) {
                final m = _list[i];
                return Card(
                  child: ListTile(
                    title: Text('${m.nama} (${m.nim})'),
                    subtitle: Text('${m.jurusan} • ${m.fakultas}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _edit(m),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _delete(m.nim),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}