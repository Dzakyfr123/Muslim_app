import 'dart:convert';
import 'package:flutter_application_2/models/surah_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class QuranController extends GetxController {
  final surahList = <SurahModel>[].obs;
  final filteredSurahList = <SurahModel>[].obs;
  final isLoading = true.obs;
  final searchQuery = ''.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSurahList();
  }

  Future<void> fetchSurahList() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final response = await http.get(
        Uri.parse('https://equran.id/api/v2/surat'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> surahData = data['data'];
        surahList.value = surahData
            .map((json) => SurahModel.fromJson(json))
            .toList();
        filteredSurahList.value = surahList;
      } else {
        errorMessage.value = 'Gagal memuat data surah';
      }
    } catch (e) {
      errorMessage.value = 'Tidak ada koneksi internet';
    } finally {
      isLoading.value = false;
    }
  }

  void searchSurah(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredSurahList.value = surahList;
    } else {
      filteredSurahList.value = surahList.where((surah) {
        return surah.namaLatin.toLowerCase().contains(query.toLowerCase()) ||
            surah.arti.toLowerCase().contains(query.toLowerCase()) ||
            surah.nomor.toString() == query;
      }).toList();
    }
  }
}
