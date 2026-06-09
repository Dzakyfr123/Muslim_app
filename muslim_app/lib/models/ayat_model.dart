class Ayat {
  final int nomor;
  final String arab;
  final String terjemahan;

  Ayat({
    required this.nomor,
    required this.arab,
    required this.terjemahan,
  });

  factory Ayat.fromJson(Map<String, dynamic> json) {
    return Ayat(
      nomor: json['nomorAyat'],
      arab: json['teksArab'],
      terjemahan: json['teksIndonesia'],
    );
  }
}
