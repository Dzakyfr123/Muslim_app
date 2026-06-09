import 'package:flutter/material.dart';
import '../repository/ayat_repository.dart';
import '../models/ayat_model.dart';

class SuratDetailPage extends StatefulWidget {
  final int nomor;
  final String namaSurat;

  const SuratDetailPage({
    super.key,
    required this.nomor,
    required this.namaSurat,
  });

  @override
  State<SuratDetailPage> createState() => _SuratDetailPageState();
}

class _SuratDetailPageState extends State<SuratDetailPage> {
  final AyatRepository repo = AyatRepository();
  List<Ayat> ayatList = [];
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchAyat();
  }

  Future<void> fetchAyat() async {
    try {
      ayatList = await repo.getAyat(widget.nomor);
    } catch (e) {
      error = e.toString();
    }
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.namaSurat),
        backgroundColor: Color(0xFF2FA084),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Text(error!))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: ayatList.length,
                  itemBuilder: (context, i) {
                    final a = ayatList[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '${a.nomor}',
                                style: TextStyle(
                                  color:Color(0xFF2FA084),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              a.arab,
                              textDirection: TextDirection.rtl,
                              style: const TextStyle(
                                fontSize: 24,
                                height: 1.8,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              a.terjemahan,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
