
import '../../core/api_service.dart';
import '../models/surat_model.dart';
import '../models/ayat_model.dart';

class QuranRepository {
  final ApiService apiService = ApiService();

  Future<List<Surat>> getSurat() async {
    final response = await apiService.get('https://equran.id/api/v2/surat');
    final List data = response['data'];
    return data.map((e) => Surat.fromJson(e)).toList();
  }

  Future<List<Ayat>> getAyat(int nomor) async {
    final response =
        await apiService.get('https://equran.id/api/v2/surat/$nomor');
    final List data = response['data']['ayat'];
    return data.map((e) => Ayat.fromJson(e)).toList();
  }
}
