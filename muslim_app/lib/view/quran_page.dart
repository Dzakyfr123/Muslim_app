import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/quran_viewmodel.dart';
import 'surat_detail_page.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuranViewModel>().fetchSurat();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuranViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran'),
        backgroundColor: Color(0xFF2FA084),
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : vm.error != null
              ? Center(child: Text(vm.error!))
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: vm.suratList.length,
                  itemBuilder: (context, i) {
                    final s = vm.suratList[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.green.shade100,
                          child: Text(
                            '${s.nomor}',
                            style: const TextStyle(color: Color(0xFF2FA084)),
                          ),
                        ),
                        title: Text(
                          s.namaLatin ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Jumlah Ayat: ${s.jumlahAyat}',
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SuratDetailPage(
                                nomor: s.nomor ?? 1,
                                namaSurat: s.namaLatin ?? '',
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
