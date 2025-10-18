import 'dart:convert';

List<ModelPegawai> modelPegawaiFromJson(String str) =>
    List<ModelPegawai>.from(json.decode(str).map((x) => ModelPegawai.fromJson(x)));

String modelPegawaiToJson(List<ModelPegawai> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModelPegawai {
  int id; // ubah dari String ke int
  String nama;
  String jabatan;
  String notelp;
  String email;
  String department;

  ModelPegawai({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.notelp,
    required this.email,
    required this.department,
  });

  factory ModelPegawai.fromJson(Map<String, dynamic> json) => ModelPegawai(
    id: int.parse(json['id'].toString()), // pastikan parsing ke int
    nama: json["nama"] ?? '',
    jabatan: json["jabatan"] ?? '',
    notelp: json["notelp"] ?? '',
    email: json["email"] ?? '',
    department: json["department"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "id": id, // tetap int
    "nama": nama,
    "jabatan": jabatan,
    "notelp": notelp,
    "email": email,
    "department": department,
  };
}
