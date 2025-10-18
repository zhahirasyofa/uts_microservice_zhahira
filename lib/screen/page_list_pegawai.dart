import 'package:flutter/material.dart';
import 'package:uts_microservice_zhahira/screen/page_edit_pegawai.dart';
import '../model/model_pegawai.dart';
import '../service/pegawai_service.dart';
import 'page_add_pegawai.dart';

class PageListPegawai extends StatefulWidget {
  const PageListPegawai({super.key});

  @override
  State<PageListPegawai> createState() => _PageListPegawaiState();
}

class _PageListPegawaiState extends State<PageListPegawai> {
  final PegawaiService _pegawaiService = PegawaiService();
  late Future<List<ModelPegawai>> _futurePegawai;

  static const Color maroon = Color(0xFF800000);

  @override
  void initState() {
    super.initState();
    _futurePegawai = _pegawaiService.getPegawai();
  }

  Future<void> _refreshData() async {
    setState(() {
      _futurePegawai = _pegawaiService.getPegawai();
    });
  }

  void _deletePegawai(int id, String nama) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Konfirmasi Hapus"),
        content: Text("Apakah kamu yakin ingin menghapus pegawai $nama?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: maroon),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await _pegawaiService.deletePegawai(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(success
                ? "Pegawai $nama berhasil dihapus"
                : "Gagal menghapus pegawai"),
            backgroundColor: success ? maroon : Colors.redAccent,
          ),
        );
        if (success) _refreshData();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Data Pegawai"),
        backgroundColor: maroon,
        centerTitle: true,
      ),
      body: FutureBuilder<List<ModelPegawai>>(
        future: _futurePegawai,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: maroon));
          } else if (snapshot.hasError) {
            return Center(child: Text("Terjadi kesalahan: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data pegawai"));
          }

          final pegawaiList = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refreshData,
            color: maroon,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: pegawaiList.length,
              itemBuilder: (context, index) {
                final p = pegawaiList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: maroon.withOpacity(0.2)),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: maroon,
                      child: Text(
                        p.nama.isNotEmpty ? p.nama[0].toUpperCase() : "?",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(p.nama),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Jabatan: ${p.jabatan}"),
                        Text("No Telp: ${p.notelp}"),
                        Text("Email: ${p.email}"),
                        Text("Dept: ${p.department}"),
                      ],
                    ),
                    trailing: Wrap(
                      spacing: 4,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blueGrey),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PageEditPegawai(
                                  pegawai: {
                                    "id": p.id, // tetap int
                                    "nama": p.nama,
                                    "jabatan": p.jabatan,
                                    "notelp": p.notelp,
                                    "email": p.email,
                                    "department": p.department,
                                  },
                                ),
                              ),
                            );
                            if (result == true) _refreshData();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: maroon),
                          onPressed: () => _deletePegawai(p.id, p.nama),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: maroon,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PageAddPegawai()),
          );
          if (result == true) _refreshData();
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Pegawai", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
