import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pasien_model.dart';

class PasienService {
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  static Future<List<Pasien>> getAll(String token) async {
    final res = await http.get(
      Uri.parse('$baseUrl/pasien'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final List data = body['data'];
      return data.map((e) => Pasien.fromJson(e)).toList();
    } else {
      throw Exception('Gagal ambil data pasien');
    }
  }

  static Future<bool> create(Pasien pasien, String token) async {
    final res = await http.post(
      Uri.parse('$baseUrl/pasien'),
      headers: {'Accept': 'application/json', 'Authorization': 'Bearer $token'},
      body: {
        'nama': pasien.nama,
        'umur': pasien.umur.toString(),
        'alamat': pasien.alamat,
      },
    );

    print(res.body); // 🔍 WAJIB untuk cek error

    return res.statusCode == 200 || res.statusCode == 201;
  }

  static Future<void> update(Pasien pasien, String token) async {
    final res = await http.put(
      Uri.parse('$baseUrl/pasien/${pasien.id}'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
      body: pasien.toJson(),
    );

    if (res.statusCode != 200) {
      throw Exception('Gagal update pasien');
    }
  }

  static Future<void> delete(String id, String token) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/pasien/$id'),
      headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
    );

    if (res.statusCode != 200) {
      throw Exception('Gagal hapus pasien');
    }
  }
}
