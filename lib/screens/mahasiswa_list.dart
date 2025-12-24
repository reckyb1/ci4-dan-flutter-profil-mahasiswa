import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../services/mahasiswa_service.dart';
import 'mahasiswa_form.dart';

class MahasiswaList extends StatefulWidget {
  const MahasiswaList({super.key});

  @override
  State<MahasiswaList> createState() => _MahasiswaListState();
}

class _MahasiswaListState extends State<MahasiswaList> {
  late Future<List<Mahasiswa>> mahasiswaFuture;

  @override
  void initState() {
    super.initState();
    mahasiswaFuture = MahasiswaService.getMahasiswa();
  }

  void refresh() {
    setState(() {
      mahasiswaFuture = MahasiswaService.getMahasiswa();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Mahasiswa')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MahasiswaForm()),
          );
          refresh();
        },
      ),
      body: FutureBuilder<List<Mahasiswa>>(
        future: mahasiswaFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Data mahasiswa kosong'));
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final mhs = data[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(mhs.nama),
                  subtitle: Text('${mhs.nim} - ${mhs.jurusan}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MahasiswaForm(mahasiswa: mhs),
                            ),
                          );
                          refresh();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await MahasiswaService.hapusMahasiswa(mhs.id);
                          refresh();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
