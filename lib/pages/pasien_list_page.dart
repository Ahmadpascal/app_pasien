import 'package:flutter/material.dart';
import '../models/pasien_model.dart';
import '../services/pasien_service.dart';
import 'pasien_form_page.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import '../constants.dart';

class PasienListPage extends StatefulWidget {
  final String token;
  const PasienListPage({super.key, required this.token});

  @override
  State<PasienListPage> createState() => _PasienListPageState();
}

class _PasienListPageState extends State<PasienListPage> {
  List<Pasien> _allPasien = [];
  List<Pasien> _filteredPasien = [];
  bool _loading = true;

  final TextEditingController _searchC = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchC.addListener(_onSearch);
  }

  void _onSearch() {
    final query = _searchC.text.toLowerCase();
    setState(() {
      _filteredPasien = _allPasien.where((p) {
        return p.nama.toLowerCase().contains(query) ||
            p.alamat.toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> _loadData() async {
    final data = await PasienService.getAll(widget.token);
    if (!mounted) return;
    setState(() {
      _allPasien = data;
      _filteredPasien = data;
      _loading = false;
    });
  }

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        backgroundColor: kPrimary,
        title: const Text('Data Pasien', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await AuthService.logout();

              if (!mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginView()),
                (route) => false, // hapus semua route sebelumnya
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kAccent,
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PasienFormPage(token: widget.token),
            ),
          );
          if (result == true && mounted) {
            _loadData();
          }
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchC,
              decoration: InputDecoration(
                hintText: 'Cari nama / alamat pasien...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _loadData,
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _filteredPasien.isEmpty
                  ? const Center(child: Text('Data pasien tidak ditemukan'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredPasien.length,
                      itemBuilder: (context, i) {
                        final p = _filteredPasien[i];
                        return Card(
                          color: kCard,
                          elevation: 4,
                          margin: const EdgeInsets.only(bottom: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: kAccent,
                              child: Text(
                                p.nama[0].toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            title: Text(
                              p.nama,
                              style: const TextStyle(
                                color: kText,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '${p.umur} tahun • ${p.alamat}',
                              style: const TextStyle(color: Colors.black54),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.blue,
                                  ),
                                  onPressed: () async {
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => PasienFormPage(
                                          token: widget.token,
                                          pasien: p,
                                        ),
                                      ),
                                    );
                                    if (result == true && mounted) {
                                      _loadData();
                                    }
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () async {
                                    await PasienService.delete(
                                      p.id!,
                                      widget.token,
                                    );
                                    _loadData();
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
