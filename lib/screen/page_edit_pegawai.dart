import 'package:flutter/material.dart';
import '../service/pegawai_service.dart';

class PageEditPegawai extends StatefulWidget {
  final Map<String, dynamic> pegawai;

  const PageEditPegawai({super.key, required this.pegawai});

  @override
  State<PageEditPegawai> createState() => _PageEditPegawaiState();
}

class _PageEditPegawaiState extends State<PageEditPegawai> {
  final PegawaiService _pegawaiService = PegawaiService();

  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _jabatanController = TextEditingController();
  final _notelpController = TextEditingController();
  final _emailController = TextEditingController();
  final _deptController = TextEditingController();

  static const Color maroon = Color(0xFF800000);

  @override
  void initState() {
    super.initState();
    _namaController.text = widget.pegawai['nama'] ?? '';
    _jabatanController.text = widget.pegawai['jabatan'] ?? '';
    _notelpController.text = widget.pegawai['notelp'] ?? '';
    _emailController.text = widget.pegawai['email'] ?? '';
    _deptController.text = widget.pegawai['department'] ?? '';
  }

  void _updatePegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await _pegawaiService.updatePegawai(
        widget.pegawai['id'].toString(),
        _namaController.text,
        _jabatanController.text,
        _notelpController.text,
        _emailController.text,
        _deptController.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(success ? "Data berhasil diubah" : "Gagal mengubah data"),
            backgroundColor: success ? maroon : Colors.redAccent,
          ),
        );
        if (success) Navigator.pop(context, true);
      }
    }
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label, {
        String? Function(String?)? validator,
        TextInputType? type,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: maroon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: maroon, width: 2),
          ),
        ),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Edit Data Pegawai"),
        backgroundColor: maroon,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildTextField(
                    _namaController,
                    "Nama Pegawai",
                    validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
                  ),
                  _buildTextField(_jabatanController, "Jabatan"),
                  _buildTextField(_notelpController, "No. Telepon",
                      type: TextInputType.phone),
                  _buildTextField(_emailController, "Email",
                      type: TextInputType.emailAddress),
                  _buildTextField(_deptController, "Department"),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: maroon,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: const Text(
                        "Simpan Perubahan",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      onPressed: _updatePegawai,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
