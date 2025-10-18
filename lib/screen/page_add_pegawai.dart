// page_add_pegawai.dart
import 'package:flutter/material.dart';
import '../service/pegawai_service.dart';

class PageAddPegawai extends StatefulWidget {
  const PageAddPegawai({super.key});

  @override
  State<PageAddPegawai> createState() => _PageAddPegawaiState();
}

class _PageAddPegawaiState extends State<PageAddPegawai> {
  final _namaController = TextEditingController();
  final _jabatanController = TextEditingController();
  final _notelpController = TextEditingController();
  final _emailController = TextEditingController();
  final _departmentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final PegawaiService _pegawaiService = PegawaiService();

  static const Color maroon = Color(0xFF800000);
  static const Color maroonDark = Color(0xFF5B0000);

  void _savePegawai() async {
    if (_formKey.currentState!.validate()) {
      final success = await _pegawaiService.addPegawai(
        _namaController.text,
        _jabatanController.text,
        _notelpController.text,
        _emailController.text,
        _departmentController.text,
      );

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pegawai berhasil ditambahkan"), backgroundColor: maroon),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal menambah pegawai"), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _jabatanController.dispose();
    _notelpController.dispose();
    _emailController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Tambah Pegawai", style: TextStyle(color: Colors.white)),
        backgroundColor: maroon,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text("Input Data Pegawai", textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: maroon)),
                  const SizedBox(height: 24),
                  _buildTextField(_namaController, "Nama", Icons.person_outline),
                  const SizedBox(height: 16),
                  _buildTextField(_jabatanController, "Jabatan", Icons.work_outline),
                  const SizedBox(height: 16),
                  _buildTextField(_notelpController, "Nomor Telepon", Icons.phone, TextInputType.phone),
                  const SizedBox(height: 16),
                  _buildTextField(_emailController, "Email", Icons.mail_outline, TextInputType.emailAddress),
                  const SizedBox(height: 16),
                  _buildTextField(_departmentController, "Department", Icons.account_tree_outlined),
                  const SizedBox(height: 28),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: maroon, padding: const EdgeInsets.symmetric(vertical: 14)),
                    onPressed: _savePegawai,
                    icon: const Icon(Icons.save),
                    label: const Text("Simpan Data", style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: maroon), padding: const EdgeInsets.symmetric(vertical: 14)),
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.cancel_outlined, color: maroon),
                    label: const Text("Batal", style: TextStyle(color: maroon)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  TextFormField _buildTextField(TextEditingController controller, String label, IconData icon, [TextInputType? type]) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: maroonDark),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: maroon, width: 2)),
      ),
      validator: (value) => value!.isEmpty ? "$label tidak boleh kosong" : null,
    );
  }
}
