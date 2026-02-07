class Pasien {
  final String? id; // nullable karena saat create belum ada
  final String nama;
  final int umur;
  final String alamat;

  Pasien({
    this.id,
    required this.nama,
    required this.umur,
    required this.alamat,
  });

  factory Pasien.fromJson(Map<String, dynamic> json) {
    return Pasien(
      id: json['id']?.toString(), // aman jika null
      nama: json['nama'] ?? '',
      umur: int.parse(json['umur'].toString()),
      alamat: json['alamat'] ?? '',
    );
  }

  Map<String, dynamic> toJson({bool includeId = false}) {
    final data = {
      'nama': nama,
      'umur': umur.toString(), // kirim sebagai string aman utk http body
      'alamat': alamat,
    };

    if (includeId && id != null) {
      data['id'] = id!;
    }

    return data;
  }
}
