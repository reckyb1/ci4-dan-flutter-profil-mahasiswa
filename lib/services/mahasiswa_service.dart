import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mahasiswa.dart';

class MahasiswaService {
  static const String baseUrl = 'http://10.0.2.2:8080/mahasiswa';

  static Future<List<Mahasiswa>> getMahasiswa() async {
    final response = await http.get(Uri.parse(baseUrl));
    final List data = json.decode(response.body);
    return data.map((e) => Mahasiswa.fromJson(e)).toList();
  }

  static Future<void> tambahMahasiswa(Mahasiswa mhs) async {
    await http.post(
      Uri.parse(baseUrl),
      body: mhs.toJson(),
    );
  }

  static Future<void> updateMahasiswa(String id, Mahasiswa mhs) async {
    await http.put(
      Uri.parse('$baseUrl/$id'),
      body: mhs.toJson(),
    );
  }

  static Future<void> hapusMahasiswa(String id) async {
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}
