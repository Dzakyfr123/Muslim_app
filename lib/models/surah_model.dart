class SurahModel {
  final int nomor;
  final String namaLatin;
  final String nama;
  final String arti;
  final int jumlahAyat;
  final String tempatTurun;

  SurahModel({
    required this.nomor,
    required this.namaLatin,
    required this.nama,
    required this.arti,
    required this.jumlahAyat,
    required this.tempatTurun,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      nomor: json['nomor'] ?? 0,
      namaLatin: json['namaLatin'] ?? '',
      nama: json['nama'] ?? '',
      arti: json['arti'] ?? '',
      jumlahAyat: json['jumlahAyat'] ?? 0,
      tempatTurun: json['tempatTurun'] ?? '',
    );
  }
}
