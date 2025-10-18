import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/model_pegawai.dart';

class PegawaiService {
  // Ganti dengan IP komputer/localhost server PHP
  static const String baseUrl = "http://192.168.17.90:8085";

  // GET list pegawai
  Future<List<ModelPegawai>> getPegawai() async {
    try {
      final url = Uri.parse('$baseUrl/list_pegawai.php');
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception("Server error: ${response.statusCode}");
      }

      final body = json.decode(response.body);

      if (body['success'] == true) {
        return modelPegawaiFromJson(jsonEncode(body['data']));
      } else {
        throw Exception(body['message'] ?? "Gagal memuat data pegawai");
      }
    } catch (e) {
      throw Exception("Error mengambil data pegawai: $e");
    }
  }

  // POST tambah pegawai
  Future<bool> addPegawai(
      String nama, String jabatan, String notelp, String email, String department) async {
    try {
      final url = Uri.parse('$baseUrl/add_pegawai.php');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'nama': nama,
          'jabatan': jabatan,
          'notelp': notelp,
          'email': email,
          'department': department,
        }),
      );

      if (response.statusCode != 200) return false;

      final body = json.decode(response.body);
      return body['success'] == true;
    } catch (e) {
      return false;
    }
  }

  // POST edit pegawai
  Future<bool> updatePegawai(
      String id, String nama, String jabatan, String notelp, String email, String department
      ) async {
    try {
      final url = Uri.parse('$baseUrl/edit_pegawai.php');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'id': id, // kirim string
          'nama': nama,
          'jabatan': jabatan,
          'notelp': notelp,
          'email': email,
          'department': department,
        }),
      );

      if (response.statusCode != 200) return false;

      final body = json.decode(response.body);
      print("Response edit: $body"); // debug
      return body['success'] == true;
    } catch (e) {
      print("Error updatePegawai: $e");
      return false;
    }
  }

  // POST hapus pegawai
  Future<bool> deletePegawai(int id) async {
    try {
      final url = Uri.parse('$baseUrl/delete_pegawai.php');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'id': id}), // kirim sebagai integer
      );

      if (response.statusCode != 200) return false;

      final body = json.decode(response.body);
      return body['success'] == true;
    } catch (e) {
      return false;
    }
  }
}
