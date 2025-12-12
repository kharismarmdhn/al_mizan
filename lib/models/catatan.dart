class Catatan {
  final String id;
  final String judul;
  final double nominal;
  final String jenis;   
  final String kategori;
  final String metode;  
  final DateTime tanggal;

  Catatan({
    required this.id,
    required this.judul,
    required this.nominal,
    required this.jenis,
    required this.kategori,
    required this.metode,
    required this.tanggal,
  });

  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: json['id']?.toString() ?? '',
      judul: json['judul'] ?? '',
      nominal: double.tryParse(json['nominal'].toString()) ?? 0.0,
      jenis: json['jenis'] ?? 'Pengeluaran',
      kategori: json['kategori'] ?? 'Lainnya',
      metode: json['metode'] ?? 'Tunai',
      tanggal: json['tanggal'] != null ? DateTime.parse(json['tanggal']) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'nominal': nominal,
      'jenis': jenis,
      'kategori': kategori,
      'metode': metode,
      'tanggal': tanggal.toIso8601String(),
    };
  }
}