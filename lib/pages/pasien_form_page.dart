import 'package:flutter/material.dart';
import '../models/pasien_model.dart';
import '../services/pasien_service.dart';

class PasienFormPage extends StatefulWidget {
  final String token;
  final Pasien? pasien;

  const PasienFormPage({super.key, required this.token, this.pasien});

  @override
  State<PasienFormPage> createState() => _PasienFormPageState();
}

class _PasienFormPageState extends State<PasienFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController namaC;
  late TextEditingController umurC;
  late TextEditingController alamatC;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    namaC = TextEditingController(text: widget.pasien?.nama ?? '');
    umurC = TextEditingController(
      text: widget.pasien != null ? widget.pasien!.umur.toString() : '',
    );
    alamatC = TextEditingController(text: widget.pasien?.alamat ?? '');
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final pasien = Pasien(
      id: widget.pasien?.id,
      nama: namaC.text,
      umur: int.parse(umurC.text),
      alamat: alamatC.text,
    );

    try {
      if (widget.pasien == null) {
        await PasienService.create(pasien, widget.token);
      } else {
        await PasienService.update(pasien, widget.token);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.pasien == null
                ? 'Pasien berhasil ditambahkan'
                : 'Data pasien berhasil diperbarui',
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal menyimpan data'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      appBar: AppBar(
        title: Text(widget.pasien == null ? 'Tambah Pasien' : 'Edit Pasien'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: Colors.white,
          elevation: 3,
          shadowColor: Colors.black12,
          // shape: RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(18),
          // ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _inputField(
                    controller: namaC,
                    label: 'Nama Pasien',
                    icon: Icons.person,
                    validator: (v) => v!.isEmpty ? 'Nama wajib diisi' : null,
                  ),
                  const SizedBox(height: 16),
                  _inputField(
                    controller: umurC,
                    label: 'Umur',
                    icon: Icons.calendar_today,
                    keyboard: TextInputType.number,
                    validator: (v) => v!.isEmpty ? 'Umur wajib diisi' : null,
                  ),
                  const SizedBox(height: 16),
                  _inputField(
                    controller: alamatC,
                    label: 'Alamat',
                    icon: Icons.location_on,
                    validator: (v) => v!.isEmpty ? 'Alamat wajib diisi' : null,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F7FFF), // biru tegas
                        foregroundColor: Colors.white,
                        elevation: 7,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      icon: _loading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.save_rounded),
                      label: Text(_loading ? 'Menyimpan...' : 'Simpan'),
                      onPressed: _loading ? null : _submit,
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

  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator,
      decoration: InputDecoration(
        hintText: label,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        filled: true,
        fillColor: const Color(0xFFF5F7FA),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
