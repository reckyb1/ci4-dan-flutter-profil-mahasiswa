import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../services/mahasiswa_service.dart';

class MahasiswaForm extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const MahasiswaForm({super.key, this.mahasiswa});

  @override
  State<MahasiswaForm> createState() => _MahasiswaFormState();
}

class _MahasiswaFormState extends State<MahasiswaForm> {
  final _formKey = GlobalKey<FormState>();
  final namaController = TextEditingController();
  final nimController = TextEditingController();
  final jurusanController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.mahasiswa != null) {
      namaController.text = widget.mahasiswa!.nama;
      nimController.text = widget.mahasiswa!.nim;
      jurusanController.text = widget.mahasiswa!.jurusan;
    }
  }

  void simpan() async {
    if (_formKey.currentState!.validate()) {
      final mhs = Mahasiswa(
        id: widget.mahasiswa?.id ?? '',
        nama: namaController.text,
        nim: nimController.text,
        jurusan: jurusanController.text,
      );

      if (widget.mahasiswa == null) {
        await MahasiswaService.tambahMahasiswa(mhs);
      } else {
        await MahasiswaService.updateMahasiswa(mhs.id, mhs);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mahasiswa == null
              ? 'Tambah Mahasiswa'
              : 'Edit Mahasiswa',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Nama wajib diisi' : null,
              ),
              TextFormField(
                controller: nimController,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'NIM wajib diisi' : null,
              ),
              TextFormField(
                controller: jurusanController,
                decoration: const InputDecoration(labelText: 'Jurusan'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Jurusan wajib diisi' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: simpan,
                child: const Text('SIMPAN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
