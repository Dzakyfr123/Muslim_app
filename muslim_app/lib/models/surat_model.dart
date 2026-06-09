class Surat {
  final int nomor;
  final String namaLatin;
  final int jumlahAyat;

  Surat({
    required this.nomor,
    required this.namaLatin,
    required this.jumlahAyat,
  });

  factory Surat.fromJson(Map<String, dynamic> json) {
    return Surat(
      nomor: json['nomor'],
      namaLatin: json['namaLatin'],
      jumlahAyat: json['jumlahAyat'],
    );
  }
}
